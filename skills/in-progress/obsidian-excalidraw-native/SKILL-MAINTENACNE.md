# Maintaining this skill

Read when changing this skill or its linked documents. Ordinary drawing work uses [SKILL.md](SKILL.md) and the relevant playbook; discovering a newer plugin version alone does not require a skill update.

## Review capabilities and disclosure on every maintenance pass

1. Confirm the running version with `obsidian vault="<vault>" obsidian-excalidraw-plugin:status`. Reload `:skill format=markdown` and `:help`, even if earlier copies are in context.
2. For each affected scenario, start with the user's task and follow the bundled skill's pointers through help, command schema, and EA/Lib API discovery. Do this before consulting the existing scenario's solution. Search by task terms before exact method names supplied by a known solution.
3. Check the applicable command schemas and API entries for both capability and usable instructions: inputs, path constraints, view selection, editing sequence, persistence, and recovery. When an entry is ambiguous, inspect the installed implementation or use an isolated probe. Upstream master is supplementary and may differ from the installed version.
4. Compare the discovered route with the local playbook. If a custom script is proposed, check available native operations, EA helpers, and relevant installed Plugin Scripts first. Inspect a candidate script's behavior and interaction requirements; a similar name does not establish equivalence.

The review is complete when every changed operation has a supported route or an explicit capability boundary, and every local workaround has a current reason to remain. Distinguish facts confirmed by schema/source inspection from behavior tested by execution. Prior knowledge of an API name is not evidence that a fresh reader would discover it.

## Decide what belongs in local guidance

| Finding | Maintenance action |
|---|---|
| Capability and discovery path already suffice | Use them; remove duplicate implementation or redundant local explanation. |
| Capability exists but the task does not lead to it | Add a short task-to-capability pointer to the relevant scenario. |
| A required constraint or operation sequence is missing | Document the verified constraint in the versioned playbook and identify the upstream disclosure gap in the maintenance report. |
| No suitable capability exists | Keep the smallest task-specific script or fallback, with its boundary and validation. |
| A newer runtime closes a documented gap | Update the new version's recipe and retire its obsolete workaround. |

Keep the review's command output and investigation notes in the session temporary directory. Report capability/disclosure findings to the user; retain only reusable operating guidance in the skill. Proposing an upstream documentation correction does not authorize publishing it.

## Place and version the guidance

- `SKILL.md`: runtime entrypoint, task routing, vault conventions, validation pointer, and one maintenance pointer.
- `references/validation.md`: version-independent persistence, visual, and navigation checks.
- `playbook/<exact-plugin-version>/<scenario>.md`: scenario-specific discovery path, operation sequence, non-obvious constraints, and completion checks. Link shared execution guidance instead of repeating it.
- This file: the maintenance procedure.

When adding a version directory, migrate only relevant, revalidated scenarios. Keep older version recipes explicitly version-scoped; update the documented-version links in `SKILL.md`. An absent version falls back to runtime discovery, not an automatic copy of an older directory.

Write scenarios for an agent without this conversation: describe the trigger and result, use parameters for paths and IDs, and explain the choice between native commands and EA. Keep current schemas, full API signatures, library settings, and script catalogs in their authoritative runtime sources rather than copying them into documentation.

## Validate the changed skill

Follow each changed route from `SKILL.md` to its destination; check relative links, version labels, and that required checks remain reachable. Run the available skill validator for frontmatter and packaging.

Test new or changed executable code and uncertain runtime assumptions on isolated artifacts within the session's single temporary directory. If the CLI requires a visible vault-relative location, follow [the script placement guidance](playbook/2.29.2/run-ea-script.md#script-placement) after confirming it applies to the running version. Repeat only affected scenarios and checks; documentation-only routing changes do not require modifying a user's drawing.

Conclude with the changed files, capability/disclosure findings, validation performed, and any behavior not exercised. Keep this delivery report out of the operating instructions.
