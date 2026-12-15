# MVP player character asset roster

These original SVG silhouettes provide readable authored references for the four supported player species: fox, boar, deer, and badger. They use the shared species palette and proportions from `CharacterVisualRules` and are suitable as texture/reference sources for desktop-scale presentation.

## Animation contract

The source files are static presentation silhouettes. The current Godot procedural character implementation remains the runtime fallback for `idle`, `walk`, `attack`, `hurt`, `downed`, and `dead`, preserving the shared rig-part names and animation contract until authored animated models are imported and verified.

| Asset | Species | Palette/readability |
|---|---|---|
| `fox.svg` | fox | warm orange with cream muzzle and pointed ears |
| `boar.svg` | boar | rust brown with broad snout and tusk-ready silhouette |
| `deer.svg` | deer | warm brown with antler silhouette |
| `badger.svg` | badger | charcoal with cream facial stripe |

## Source and license

- Tool: repository-authored SVG markup.
- Source: original shapes and colors created for this project; no external or copyrighted elements.
- License/status: project-authored, `MVP_APPROVED_PENDING_ART_REVIEW`.
- Date: 2026-12-15.
- Import: Godot may import the SVGs as textures or use them as authored-model references; retain procedural fallback during runtime verification.
