# Run an EA script — plugin 2.29.2

Use when the native command schema cannot express the requested operation and existing EA helpers can. For ordinary edits, follow the bundled CLI workflow directly.

## Discover the contract

Read `:schema action=script`, then use `:api surface=ea query=<task-term>` and `name=<method>` for the methods needed by the script. `:api surface=lib` exposes the supported installed Lib reference. In all commands, use `obsidian vault="<vault>" obsidian-excalidraw-plugin:<command>`.

The script receives `ea`, `utils.input` for structured arguments, and `utils.excalidrawLib` for the installed runtime. Pass task paths, IDs, and geometry through `args`, rather than interpolating them into JavaScript. Specify the drawing `path` and a `view` when needed to disambiguate open views.

## Script placement

In this version, `script` must name an existing **visible vault-relative** file: an OS absolute path or a path under a dot-directory such as `.agents/` is rejected. The bundled skill says “local script file” and the schema says “script path”; neither fully discloses this constraint. Use a Markdown Plugin Script; `.js` additionally requires the plugin's JavaScript-file setting.

Keep temporary scripts and outputs in the session's single temporary directory. When native CLI execution is needed, that directory must be visible within the vault. If the session directory is currently outside the vault, relocate and reuse it at a suitable visible temporary path, updating dependent paths; move it back after use if appropriate. Durable scripts may live in the configured Plugin Scripts location. Do not place temporary runtime scripts in the hidden skill directory.

## Edit and save

1. Read the target scene and resolve all requested IDs before changing it. One-shot scripts are not transactions; a failure can leave partial changes.
2. For existing elements, use `copyViewElementsToEAforEditing` to copy the affected set into the EA workbench. Modify those copies; EA creation helpers also populate the workbench.
3. Await `addElementsToView` with deliberate positioning, save, and stacking choices. With `repositionToCursor=false`, coordinates stay explicit; copied existing elements retain their scene order. Choose `newElementsOnTop` for newly added elements according to the scene.
4. Read back live and disk state. Script completion alone does not prove persistence. Follow [validation](../../references/validation.md) for the affected relationships and appearance.

Invoke `:script` with `trusted=true`, a unique `requestId`, an exact script path, and structured `args`; obtain current field syntax from the schema. Await all asynchronous work. The runner cleans up its one-shot EA instance, and utility prompts fail with `INTERACTION_REQUIRED`, so adapt interactive Plugin Scripts before noninteractive execution.

If the script outcome is unknown, inspect the receipt and scene before retrying. Use the bundled skill's recovery rules; rerunning arbitrary code can duplicate changes.
