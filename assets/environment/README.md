# Forest environment asset pack

These original SVG assets are lightweight authored presentation sources for the MVP forest slice. They are intentionally engine-neutral so Godot can import them as textures or use them as visual references while the existing procedural 3D fallback remains active.

| Asset | Intended use | Collision/readability note |
|---|---|---|
| `ground_tile.svg` | Repeatable forest floor texture | Decorative only; walkability remains controlled by the existing arena bounds. |
| `tree.svg` | Tree canopy/trunk prop | Treat as an obstacle only when paired with an explicit gameplay collision shape. |
| `bush.svg` | Bush cover/ground dressing | Decorative by default; keep silhouettes below player readability height. |
| `rock.svg` | Rock obstacle/edge dressing | Add collision separately; preserve clear navigation lanes. |
| `fence.svg` | Destructible fence visual | Map to existing fence segment IDs and HP/destruction contract; asset itself has no authority. |
| `shrine_portal.svg` | Shrine or portal event prop | Decorative presentation source; event state and objective remain server-authoritative. |

## Source and license

- Tool: repository-authored SVG markup.
- Source: original shapes and colors created for this project; no external or copyrighted elements.
- License/status: project-authored, `MVP_APPROVED_PENDING_ART_REVIEW`.
- Date: 2026-12-15.
- Import: Godot may import these as SVG textures; retain procedural fallbacks until runtime scene verification approves replacement.
