# Frame existing elements — plugin 2.29.2

Use to put an existing diagram or chosen subset into a real Excalidraw Frame while retaining element positions, IDs, links, and connector relationships.

## Discover the operation

Follow the bundled skill to `:schema action=apply`. The add skeleton supports `type=frame` and `children`; the update whitelist does not expose `frameId`. For assigning existing scene elements, discover `:api surface=ea query=frame`, then inspect `copyViewElementsToEAforEditing` and `addElementsToView` by name.

`addFrame` and `addElementsToFrame` have signatures but empty descriptions in this version. The latter operates on elements already in the EA workbench. This is why copying existing elements precedes frame assignment. The Plugin Script “Box Selected Elements” creates a grouped rectangle, which does not provide Frame membership.

## Wrap the selected content

Use [the EA script runner](run-ea-script.md) for the assignment:

1. Read the live scene and identify the intended members, including their bound labels and the connectors that belong inside the Frame. Inspect existing `frameId` values; resolve whether existing Frames should be retained or their members reassigned before proceeding.
2. Compute bounds from the intended members, with enough space for strokes, labels, and the Frame title. Keep their coordinates unchanged.
3. Copy the intended members into the EA workbench. Create the Frame with `addFrame`, then call `addElementsToFrame(frameId, memberIds)` using the returned Frame ID and the copied IDs. For an existing target Frame, copy that Frame into the workbench too.
4. Add the workbench elements back to the view with saving enabled and cursor repositioning disabled. Read back live and persisted state.

Creating the surrounding rectangle or Frame outline alone does not assign membership. Verify each intended member's `frameId`, and ensure unrelated elements retain their prior ownership and geometry.

## Check the result

Follow [validation](../../references/validation.md), comparing against the pre-edit scene. Inspect clipping, title clearance, stacking, and connector endpoints in the exported image. Preserve note prose, properties, and links.

If the same task also redraws connected modules, inspect `:api surface=ea name=addArrow` before creating arrows. Its object bindings, fixed points, and bind modes are already documented. Choose them explicitly when fidelity requires an endpoint at a particular point; coordinates alone do not establish the intended bound endpoint.
