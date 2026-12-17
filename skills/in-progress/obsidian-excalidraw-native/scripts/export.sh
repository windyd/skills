#!/usr/bin/env bash
# Export through the running Obsidian Excalidraw plugin. Bash 3.2 compatible.
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: export.sh [--vault NAME] DRAWING OUTPUT [key=value ...]

DRAWING is vault-relative. OUTPUT may be absolute (e.g. /tmp/session/flow.svg)
or vault-relative, and ends in .svg or .png.
Defaults: vault=obsidianVault source=disk theme=light padding=25
Each invocation generates a requestId unless you supply one.

Additional native export parameters are passed as separate arguments:
  source=live view=... theme=dark padding=40 overwrite=true
  scale=2 maxWidth=1600 maxHeight=1200 maxPixels=4000000
  'area={"x":0,"y":0,"width":800,"height":600}'
  'imagePolicy={"default":"placeholder"}'

Example:
  export.sh 'Excalidraw/Flow.excalidraw.md' /tmp/codex-session-example/flow.svg \
    padding=40 'area={"x":0,"y":0,"width":800,"height":600}'

Requires: obsidian, jq, and a running Obsidian instance with the plugin.
Absolute outputs additionally require python3.
Progress and completion messages go to stderr; stdout contains the JSON receipt.
The script fails if export, delivery, or temporary-file cleanup fails.
It does not change embeddings or auto-export settings. For inspection, reuse
your session directory under the OS temporary directory. Absolute outputs use
a temporary export file in the vault, then copy it out and remove that file.
The receipt includes delivery.path for the final absolute output. Use a fresh
requestId for each absolute-output call; recover receipts with native :result.
EOF
}
log() { printf '[export] %s\n' "$*" >&2; }
fail() { printf 'export.sh: %s\n' "$*" >&2; exit 2; }

vault=obsidianVault
while (( $# )); do
  case "$1" in
    --help|-h) usage; exit 0 ;;
    --vault)
      (( $# >= 2 )) || fail '--vault requires a value'
      [[ -n "$2" ]] || fail 'vault must not be empty'
      vault=$2; shift 2 ;;
    --) shift; break ;;
    --*) fail "unknown option: $1" ;;
    *) break ;;
  esac
done
(( $# >= 2 )) || { usage >&2; exit 2; }
drawing=$1
output=$2
shift 2
[[ -n "$drawing" && -n "$output" ]] || fail 'drawing and output are required'
case "$drawing" in /*) fail 'drawing must be vault-relative' ;; esac
case "$output" in *.svg|*.png) ;; *) fail 'output must end in .svg or .png' ;; esac

keys='|'
overwrite=false
for arg in "$@"; do
  [[ "$arg" =~ ^[A-Za-z][A-Za-z0-9]*= ]] || fail "expected key=value: $arg"
  key=${arg%%=*}
  case "$key" in
    path|out|vault|command|apiVersion|input|json)
      fail "$key is controlled by the wrapper; use positional paths or --vault" ;;
  esac
  [[ "$keys" != *"|$key|"* ]] || fail "duplicate parameter: $key"
  keys="$keys$key|"
  if [[ "$key" == overwrite ]]; then overwrite=${arg#*=}; fi
done

command -v obsidian >/dev/null || fail 'obsidian is not on PATH'
command -v jq >/dev/null || fail 'jq is not on PATH'
native_output=$output
staged_file=''
stage='准备导出'
cleanup() {
  if [[ -n "$staged_file" && -f "$staged_file" ]]; then
    if rm -f -- "$staged_file"; then
      log '临时文件已清理'
      staged_file=''
    else
      log "临时文件清理失败：$staged_file"
      return 1
    fi
  fi
}
on_exit() {
  local rc=$?
  trap - EXIT
  if ! cleanup; then
    if (( rc == 0 )); then rc=1; fi
  fi
  if (( rc != 0 )); then log "失败：${stage}（退出码 ${rc}）"; fi
  exit "$rc"
}
trap on_exit EXIT
log "正在导出：$drawing"
case "$output" in
  /*)
    command -v python3 >/dev/null || fail 'python3 is required for absolute outputs'
    [[ ! -d "$output" ]] || fail 'output is a directory'
    if [[ -e "$output" || -L "$output" ]]; then
      [[ "$overwrite" == true ]] || fail 'output exists; supply overwrite=true to replace it'
    fi
    vault_root=$(obsidian "vault=$vault" vault info=path)
    [[ "$vault_root" == /* && -d "$vault_root" ]] || fail 'could not resolve the local vault directory'
    # Choose a unique export name in the vault root; do not pre-create the file.
    native_output=$(python3 - "$vault_root" "${output##*.}" <<'PY_STAGE'
import os, sys, uuid
name = 'excalidraw-export-' + uuid.uuid4().hex + '.' + sys.argv[2]
if os.path.lexists(os.path.join(sys.argv[1], name)):
    raise SystemExit('Export staging name collision.')
print(name)
PY_STAGE
)
    staged_file="$vault_root/$native_output"
    ;;
esac
args=("vault=$vault" 'obsidian-excalidraw-plugin:export' "path=$drawing" "out=$native_output")
for default in source=disk theme=light padding=25; do
  key=${default%%=*}
  if [[ "$keys" != *"|$key|"* ]]; then args+=("$default"); fi
done
if [[ "$keys" != *'|requestId|'* ]]; then
  args+=("requestId=export-$(date -u +%Y%m%dT%H%M%S)-$$-$RANDOM-$RANDOM")
fi
# Quoted arrays preserve paths and JSON values literally, without eval.
if (( $# )); then args+=("$@"); fi
# The unique staging path belongs to this invocation; user overwrite applies
# separately to the final destination. Avoid duplicate native overwrite args.
if [[ -n "$staged_file" ]]; then
  filtered=()
  for arg in "${args[@]}"; do
    case "$arg" in overwrite=*) ;; *) filtered+=("$arg") ;; esac
  done
  args=("${filtered[@]}" overwrite=false)
fi

stage='原生导出'
if receipt=$(obsidian "${args[@]}"); then
  :
else
  rc=$?
  printf '%s\n' "$receipt"
  exit "$rc"
fi
if ! printf '%s\n' "$receipt" | jq -e \
  'type == "object" and .command == "export" and .ok == true and .persistence == "saved"' >/dev/null; then
  printf '%s\n' "$receipt"
  printf 'export.sh: native receipt did not confirm a saved export; inspect the receipt above.\n' >&2
  exit 1
fi

if [[ -n "$staged_file" ]]; then
  stage='保存输出'
  log "正在保存：$output"
  python3 - "$staged_file" "$output" "$overwrite" <<'PY_COPY'
import os, shutil, sys
from pathlib import Path
src, dest, overwrite = sys.argv[1:]
if not os.path.isfile(src) or os.path.getsize(src) == 0:
    raise SystemExit('Native export did not produce the expected staging file.')
Path(dest).parent.mkdir(parents=True, exist_ok=True)
# Exclusive creation prevents an unrequested overwrite, including a late race.
with open(dest, 'wb' if overwrite == 'true' else 'xb') as target, open(src, 'rb') as source:
    shutil.copyfileobj(source, target)
PY_COPY
  stage='清理临时文件'
  cleanup
  receipt=$(printf '%s\n' "$receipt" | jq --arg path "$output" '. + {delivery: {path: $path, status: "saved"}}')
fi
stage='输出结果'
summary=$(printf '%s\n' "$receipt" | jq -r '"\(.data.width // "?") × \(.data.height // "?")，\(.data.bytes // "?") bytes"')
printf '%s\n' "$receipt"
log "完成：${output}（${summary}）"
