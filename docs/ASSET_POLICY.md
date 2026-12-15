# Asset policy

## Review states

- `APPROVED_SOURCE`: the repository may retain and reference the source because provenance, license notes, dimensions, and intended use are recorded. This state does not make the asset runtime-authoritative.
- `REVIEW_NEEDED`: the source may remain as a concept or candidate, but commercial publication, runtime replacement, or external redistribution requires an additional review recorded in the registry.
- `FALLBACK_ONLY`: the source is not approved for runtime replacement; keep the existing procedural or placeholder implementation active.

## Required metadata

Every tracked visual asset must record its source/tool, creation date when known, license or usage status, dimensions/viewBox, intended use, runtime reference or fallback, and an owner for any unresolved review. Generated import metadata is not an authored source and must not be approved independently.

## Authored source checks

Project-authored SVGs may be marked `APPROVED_SOURCE` when they contain no external or scraped media, have a bounded viewBox, and remain presentation-only. Approval does not infer collision, damage, loot, event completion, rewards, or other gameplay state from pixels, filenames, or imported metadata.

Before an authored source replaces a procedural fallback, verify import success, top-down readability, scale/hitbox alignment, required animation or state coverage, and the relevant client smoke. Keep the fallback active when any check is unavailable or fails.

## Generated concept checks

Generated PNG concepts remain `REVIEW_NEEDED` until tool terms, similarity, publication rights, and final runtime suitability are confirmed. They are direction references only and must not be loaded as gameplay assets or treated as final models, sprites, textures, or animation sources.

## Review record

The asset registry is the source of truth for per-file decisions. Reviews must state the concrete follow-up for every `REVIEW_NEEDED` or `FALLBACK_ONLY` group and must never silently change a source's license or provenance.
