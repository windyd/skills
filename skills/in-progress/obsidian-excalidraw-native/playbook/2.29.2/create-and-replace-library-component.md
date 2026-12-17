# Create or replace a library component — plugin 2.29.2

Use to make a reusable native component matching a drawing's style, or to replace a component while preserving the drawing's connections and navigation.

## Discover before implementing

Check `:help` and `:schema action=apply` for available primitives and insertion operations. Use `:icons` when a standard editable icon fits. Search `:api surface=ea query=clone` before writing any ID-remapping code: `cloneElements` remaps containers, bound elements, groups, and bindings among the copied elements; `cloneElement` only creates a single clone with a new ID.

This version has no dedicated native CLI command for stencil-library storage or relationship-preserving component replacement. `:api query=library` mainly returns unrelated SVG-color helpers whose descriptions mention the Script Library. An empty or noisy search is not proof that the plugin has no library support; inspect its configured library storage and installed implementation when needed.

## Create a reusable component

1. Inspect nearby elements for stroke, fill, font, roughness, proportions, and stacking. Build native editable primitives using CLI skeletons or EA helpers; group the component and bind its label to the intended container.
2. Export a preview through the installed renderer and check both the component alone and its fit with nearby elements. See [inspection and export](inspect-and-export.md).
3. Read the plugin's `libraryStorageMode`, `libraryFolderPath`, and `libraryFileName`. With vault storage, this version aggregates `.excalidrawlib` files from the configured folder. Save a separately named library file for a new component to preserve existing libraries. For legacy storage, inspect the supported storage route before writing; creating a folder alone does not switch modes.
4. Follow the format of a valid installed library: an `excalidrawlib` document with `libraryItems`, stable item identity, and native element data. Normalize reusable coordinates and remove source-scene Frame ownership and external bindings. Include any assets required by the component. Keep task-specific article destinations in the drawing unless the library item is intentionally specific to that destination.
5. Confirm that the plugin loads the item from the intended file and that its internal relationships resolve. Check the existing libraries remain intact. A library item's `published` status is a palette property and does not by itself mean it was uploaded publicly.

## Replace a component in a drawing

Use [the EA script runner](run-ea-script.md) for operations outside the native update schema.

1. Read the current component, its group and Frame, linked labels, and all incoming/outgoing bindings. Use current geometry; a user may have moved it since the library component was designed.
2. Clone the library element set with `cloneElements`, then place it at the target location. Reassign Frame membership for the destination scene. Validate internal references and handle any relationships outside the copied set explicitly.
3. Choose how to preserve external connectors. A compatible existing shape can remain as a transparent connector anchor with its ID and geometry retained; otherwise rebind the affected arrows to the intended replacement shape and update reciprocal references. A preserved anchor must move with the replacement group and remain appropriate for its hit area.
4. Preserve the requested note links and independently accessible destinations. Delete only superseded visual elements, repairing references to removed labels or containers. Merge the edited and new elements into the view and save.
5. Read back persisted state and follow [validation](../../references/validation.md). Check the new component's appearance, link hit areas, Frame/group membership, external arrow endpoints, and unchanged neighboring content.

`cloneElements` handles internal ID remapping; it does not decide which existing scene connectors should attach to the replacement. That decision belongs to the replacement operation.
