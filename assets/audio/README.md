# MVP audio slots

This directory is a sourcing and integration contract only. No audio files are committed until they have an explicit source and license record. Missing audio must remain silent and must never block scene loading.

| Slot | Trigger | Suggested duration | Mix guidance | Fallback |
|---|---|---:|---|---|
| `player.attack` | local attack presentation | 0.1–0.4 s | low-volume, no gameplay timing dependency | silent |
| `enemy.hit` | authoritative hit presentation | 0.05–0.2 s | short and non-spammy | silent |
| `enemy.death` | authoritative defeat/despawn | 0.2–0.8 s | readable but lower priority than player actions | silent |
| `player.revive` | revive accepted/recovered | 0.3–1.0 s | positive, no looping | HUD feedback only |
| `loot.pickup` | accepted inventory insertion | 0.1–0.4 s | positive confirmation | inventory text feedback |
| `director.event_start` | event becomes active | 0.3–1.5 s | distinguishable from combat | event HUD label |
| `director.event_terminal` | event succeeds/fails | 0.3–1.5 s | success/failure variants optional | event HUD label |
| `forest.ambience` | arena loaded | loop | optional, low priority | silence |

Technical contract: prefer `.ogg` for looped ambience and short `.wav`/`.ogg` for effects, use project sample-rate/import defaults, keep clips normalized without destructive clipping, and document loop points. Audio is presentation-only; it must not drive attack timing, revive timing, loot acceptance, or event completion.

Before adding a file, record its source, author, license, acquisition date, format, duration, and intended slot in `docs/ASSET_REGISTRY.md`. Do not commit generated exports, scraped game audio, or files with unclear redistribution rights.
