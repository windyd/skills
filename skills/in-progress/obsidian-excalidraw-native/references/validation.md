# Drawing validation

Use after creating or editing a drawing. Apply the checks relevant to the changed elements and their relationships; preserve a baseline for unrelated content when editing an existing scene.

## Persistence and structure

Check the native command's `ok`, `mutation`, and `persistence` fields. A completed script does not establish that its changes were saved. Read back the live scene and the persisted drawing, following runtime pagination/revision rules, and compare the intended result.

Verify that frame membership, groups, text containers, connector bindings, and referenced assets resolve. Check that unrelated elements and the note's prose/properties remain intact. Use returned ID mappings where available; if serialization changes IDs, compare the persisted relationships and element roles as well as geometry and content.

## Visual checks

Inspect the saved result in an actual Excalidraw view and inspect an exported PNG/SVG at both overview and readable-detail scale. Check:

- Text, images, and formulas load, fit their containers, and remain legible and uncropped.
- Arrows remain visible above backgrounds, avoid labels, and point to the correct modules. Bound connectors remain attached after nodes move.
- Spacing, alignment, colors, and emphasis make the relationships clear; link icons/prefixes do not obscure labels.
- For a layout-preserving redraw, compare placement, grouping, and flow against the source image.

Correct defects and repeat the affected checks. Report any view or visual inspection that could not be completed.

When a drawing is embedded in a note, verify that the embed displays the drawing itself; property panels and interface icons are not evidence of successful rendering. If native rendering fails, diagnose the embed while preserving its native target and existing export settings. Report any unresolved rendering issue; a successful temporary export verifies the drawing's appearance, not the note's embed.

## Link checks

When a drawing contains internal links:

1. Compare the requested module-to-note/section mapping with element links and raw/original text, including every link in multi-link labels. Detect missing links as well as invalid targets.
2. Resolve every destination relative to the drawing using Obsidian's metadata cache (for example, `app.metadataCache.getFirstLinkpathDest(linkpath, drawingPath)`). Check heading/block targets too; same-file subpaths target the drawing itself. Inspect the note when its cache is stale or missing, and use exact paths to disambiguate duplicate basenames.
3. Within the user's permitted tools, inspect links in the ready Excalidraw view and exercise representative interactions for each pattern used: shape links, text links, multi-link labels, and heading/block navigation. Confirm the intended note/section opens. Programmatic resolution covers all destinations even when UI interaction is sampled.

If overlays interfere with a link, use a clear separate link label or a small transparent container for its bound label, then check the resulting hit area. Verify discoverability/backlinks when requested. Fix unresolved targets and mapping mismatches; state any interaction that remains unverified.

## Inspection limits

Programmatic scene inspection and rendered exports can validate structure and appearance without computer use. They do not establish click behavior. When interaction is unavailable or excluded by the user, complete the permitted checks and explicitly report navigation interactions as unverified.
