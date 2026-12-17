---
name: obsidian-excalidraw-native
description: Create and edit Obsidian Excalidraw drawings using the installed plugin's bundled CLI skill, with this vault's drawing conventions and visual and wikilink validation.
---

# Obsidian Excalidraw Native

## Load the installed CLI skill

Before drawing operations, read and follow the running plugin's bundled instructions:

```sh
obsidian vault="<target vault>" obsidian-excalidraw-plugin:skill format=markdown
```

Reuse those instructions within the session; reload them after a plugin update or vault switch. Use the running plugin's help, schema, and API discovery for current capabilities and contracts. If loading fails, diagnose with installed help and report any remaining limitation; online master may describe a different version.

## Choose the operation path

Check the running plugin version with `obsidian-excalidraw-plugin:status`. Read only the relevant scenario under `playbook/<plugin-version>/`:

| Task | Scenario filename |
|---|---|
| Put existing elements in a Frame while preserving their relationships | `frame-existing-elements.md` |
| Create a reusable library component or replace an existing component | `create-and-replace-library-component.md` |
| Inspect a drawing or export an overview, region, or element subset | `inspect-and-export.md` |
| Execute custom EA operations after checking existing capabilities | `run-ea-script.md` |

Documented version: [2.29.2](playbook/2.29.2/). Playbooks provide discovery paths, operation sequences, and verified constraints. Confirm relevant capabilities through runtime help/schema/API before using a recipe. If no matching version or scenario exists, proceed from the running plugin's instructions; older playbooks require revalidation.

Prefer supported CLI operations. Before writing a custom script, use API discovery to check for existing EA helpers; keep custom code limited to the task-specific work that remains.

## Vault conventions

- Create new drawings at `Excalidraw/<title>.excalidraw.md` unless the user chooses another path or format. Preserve an existing drawing's format, prose, properties, assets, and unrelated elements.
- Embed drawings in notes using native Excalidraw wikilinks, such as `![[Excalidraw/<title>.excalidraw.md]]`. Keep PNG/SVG exports used for visual validation in the session temporary directory. Create persistent image copies, replace native embeds with images, or enable auto-export only when the user requests that delivery format or workflow.
- Prefer ordinary text with `fontFamily: 2` unless the user or design calls for another font. Keep labels bound to their intended shapes and requested math rendered as formulas.
- Inspect the source image or existing drawing before a redraw. When preserving layout, retain relative placement, grouping, flow directions, and required modules while improving readability.
- Use navigable wikilinks for note references: `[[Note|label]]`, `[[Note#Exact Heading|label]]`, or `[[Note#^block-id|label]]`. Keep multiple article destinations independently accessible through element links or text links; metadata alone is insufficient.

## Validate and deliver

Read [validation.md](references/validation.md) before validating a drawing. Verify persistence, inspect the ready Excalidraw view, and inspect an exported PNG/SVG at overview and readable-detail scale. For internal links, verify the requested mapping, resolve every destination, and check representative navigation interactions within the user's permitted tools.

Correct defects and repeat affected checks. Deliver the editable drawing's path/link, checks completed, and any unverified behavior.

## Skill maintenance

When maintaining this skill, follow [SKILL-MAINTENACNE.md](SKILL-MAINTENACNE.md), including the required review of plugin CLI capabilities and the bundled skill's progressive disclosure chain.
