# MVP VFX slots

This directory defines presentation-only slots for the MVP. It intentionally contains no generated binaries or unlicensed media. Runtime code should keep its procedural fallback when a slot is empty.

| Slot | Trigger | Required behavior | Current source | Fallback |
|---|---|---|---|---|
| `attack.melee` | sword slash/spin/thrust/cleave | short arc readable from the desktop camera | `../effects/melee_arc.svg` | procedural `CombatVisual` arc |
| `attack.projectile` | volley/fire bolt/ice bolt | short projectile trail or bolt | `../effects/projectile.svg` | procedural projectile mesh |
| `attack.area` | nova/arcane burst | brief radial burst with no gameplay collision | `../effects/burst.svg` | procedural ring/burst mesh |
| `enemy.hit` | authoritative non-lethal hit result | brief hit flash/recoil cue | future approved source | `EnemyView.play_hit()` |
| `enemy.death` | authoritative despawn/defeat | short fade/shrink marker | future approved source | `EnemyView.play_death()` |
| `player.revive` | revive state transition | clear but non-blocking revive cue | future approved source | HUD text feedback |
| `director.event` | event lifecycle state | status/objective emphasis only | future approved source | event HUD label |
| `loot.pickup` | accepted pickup result | small positive feedback cue | future approved source | inventory pickup feedback |

Import notes: prefer SVG or small Godot-native scenes for these symbols; keep textures unshaded/readable, avoid full-screen effects, and do not encode damage, range, cooldown, or reward logic in a visual asset. Every replacement must preserve the slot name and current procedural fallback.

License rule: only project-authored, explicitly approved, or properly documented third-party sources may replace a future slot. Record source, author, license, date, dimensions, and import settings in `docs/ASSET_REGISTRY.md` before runtime use.
