# Inspect and export — plugin 2.29.2

Use for scene inspection, whole-drawing previews, rectangular detail views, or an exact element subset. Prefer native read/export operations for the first three cases.

## Discover and choose the source

Read `:schema action=read` and `:schema action=export`. Use an exact drawing path, `source=live` for the current view or `source=disk` for persisted content, and the view ID when multiple views exist. Follow the bundled skill's pagination and revision rules; one page may not contain the whole scene.

Read `detail=elements` for geometry and relationships, or `detail=images` for asset inventory. Native read avoids custom scene-dump scripts. An explicit `:open` can run configured drawing scripts, so use it when a ready view is needed, rather than for a disk-only inventory.

## Export an overview or region

Use `:export` with `out=<visible-vault-relative.svg-or-png>` and a unique `requestId`. Add `area={"x":...,"y":...,"width":...,"height":...}` for a rectangular detail view. Read the schema for output limits, image policies, theme, scale, and overwrite behavior.

Keep inspection outputs in the session temporary directory. For an absolute output path outside the vault, use the [Bash wrapper](#bash-wrapper) below. Direct native export accepts vault-relative output paths. Inspect the resulting image, including a readable-detail view when the overview makes labels too small. Live export does not save the drawing.

## Bash wrapper

Use [`scripts/export.sh`](../../scripts/export.sh) for repeated exports. It accepts a drawing path, output path, optional `--vault`, and additional native `key=value` arguments. The drawing path is vault-relative. The output may be absolute; for inspection, reuse the session directory under the OS temporary directory. The vault does not need a `tmp/` directory.

```bash
bash .agents/skills/obsidian-excalidraw-native/scripts/export.sh \
  --vault obsidianVault \
  'Excalidraw/Flow.excalidraw.md' \
  /tmp/codex-session-example/flow.svg \
  padding=40 \
  'area={"x":0,"y":0,"width":800,"height":600}'
```

The wrapper defaults to `source=disk`, `theme=light`, and `padding=25`; explicit values override these defaults. It generates a unique request ID unless `requestId=...` is supplied. Use a fresh ID for changed requests; reuse an ID only to recover the receipt for the identical request. Output format follows the `.svg` or `.png` extension. Existing outputs require explicit `overwrite=true`.

Absolute outputs additionally require `python3`. The native API exports inside the vault, so the wrapper uses one uniquely named temporary file in the vault root, exports there, copies it to the requested absolute path, and removes the temporary file. It adds `delivery.path` to the receipt. Use a fresh request ID for each absolute-output invocation; retrieve an earlier receipt through native `:result` rather than rerunning the wrapper.

Requires `obsidian` and `jq`. Progress, cleanup, failure, and completion messages go to stderr; completion is reported only after export, delivery, and cleanup succeed. Stdout contains the native JSON receipt (with `delivery` added for absolute outputs); a CLI failure or a receipt without `ok:true` and `persistence:saved` produces a nonzero exit. Other export parameters are passed through without shell evaluation; discover supported fields with `:schema action=export` or run the wrapper with `--help` for examples. The wrapper does not change note embeds or auto-export settings.

## Export an exact element subset

The CLI supports `selectedOnly` for the current live selection but has no explicit `ids` export field in this version. A rectangular area can include intersecting elements outside the intended component.

For an exact subset without changing selection, inspect `:api surface=ea name=createViewSVG` and use [an EA script](run-ea-script.md). Supply `elementsOverride` with the complete desired set, including required labels/containers and any intended connectors. It replaces the exported set; it is not a scene patch. Set `exportArea` and Frame rendering options when a fixed viewport or clipping policy is required.

Alternatively, for a standalone component preview, copy elements into an EA workbench and use its `createSVG`/`createPNG` helpers after inspecting their signatures. Copy image data when the subset contains images. Exporting a workbench does not require merging it into the drawing.

Finish with [validation](../../references/validation.md): an exported image verifies appearance, while live/disk read-back verifies persistence and relationships.
