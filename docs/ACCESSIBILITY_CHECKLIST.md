# MVP accessibility and readability checklist

This checklist is a manual review companion to the tokenized accessibility presenter. It applies to the desktop HUD, creator, combat feedback, inventory, effects, and forest presentation.

## Contrast and text

- [ ] Normal text reaches at least 4.5:1 contrast against its panel or world backdrop.
- [ ] Large text and essential graphical cues reach at least 3:1 contrast.
- [ ] Supporting text remains readable at the default 12 px role; no critical information is below that size.
- [ ] Text-scale review passes at 125% and 150% without clipped labels or inaccessible controls.

## State communication

- [ ] Damage, danger, downed, reward, effect, unavailable, and reconnect states use a label/icon/shape in addition to color.
- [ ] Rarity is readable from its label or symbol when hue is unavailable or ambiguous.
- [ ] Accepted and rejected actions have distinct text or icon feedback, not only green/red color.
- [ ] Focused, selected, disabled, and unavailable controls have distinct outlines or patterns.

## Motion and browser review

- [ ] Hit flashes, telegraphs, and reward motion are brief and do not obscure the arena or text.
- [ ] No effect flashes rapidly enough to create a seizure risk; provide a reduced-motion follow-up before public playtest.
- [ ] Review at 1280x720 and 1920x1080 with a two-player forest scene and several enemies.
- [ ] Review with grayscale/color-vision simulation and record any ambiguous state in the issue tracker.

## Scope boundary

The presenter and this checklist do not change server authority, combat outcomes, inventory identity, or protocol payloads. Runtime panel wiring, browser capture, and reduced-motion settings remain follow-up work.
