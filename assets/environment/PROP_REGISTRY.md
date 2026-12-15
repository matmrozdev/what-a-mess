# MVP environment and event prop registry

This registry describes the authored forest and event-prop sources without making them authoritative gameplay objects. Runtime scenes may use these files as references or textures while the existing procedural presentation remains the safe fallback.

| Prop ID | Source | Intended presentation | Runtime fallback | Authority boundary |
|---|---|---|---|---|
| `ground_tile` | `ground_tile.svg` | Repeatable forest floor dressing | Procedural arena ground | Arena bounds and walkability remain runtime rules. |
| `tree` | `tree.svg` | Canopy/trunk landmark | Procedural tree mesh | Collision requires an explicit gameplay shape; the asset has none. |
| `bush` | `bush.svg` | Low ground dressing | Procedural bush mesh | Decorative by default; no cover or blocking semantics. |
| `rock` | `rock.svg` | Edge/obstacle dressing | Procedural rock mesh | Collision is added separately and must preserve navigation lanes. |
| `fence` | `fence.svg` | Destructible fence visual | Procedural fence segment | Segment ID, HP, destruction, and collision follow `forest_rules`; the asset has no authority. |
| `shrine_portal` | `shrine_portal.svg` | Shrine/portal event landmark | Procedural cabin/event marker | Event state, objective, reward, and interaction remain server-authoritative. |

## Import and fallback contract

- Every source is project-authored SVG with status `MVP_APPROVED_PENDING_ART_REVIEW`; no external media is bundled.
- Import may produce a texture or a future authored 3D reference. Keep the existing procedural visual available when import metadata, materials, or dimensions are missing.
- Do not infer collision, damage, loot, event completion, or interaction from pixels or filenames.
- Future runtime references should use the stable prop IDs above, not display names or source filenames.
- A missing or unknown prop ID must resolve to the procedural fallback and emit no gameplay-side state.
- Before replacing a fallback, verify readability at the top-down camera, fence destruction behavior where applicable, and event-marker visibility in the client presentation smoke.

Current status: registry prepared; authored sources remain pending art review and are not runtime-authoritative.
