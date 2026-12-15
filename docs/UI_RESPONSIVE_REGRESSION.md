# Responsive UI regression evidence

The headless geometry smoke checks the desktop MVP viewport sizes `1280x720` and `1920x1080`.

It verifies that the HUD bounds remain inside the viewport, the right-side inventory and equipment panels do not overlap, and neither panel is clipped by the right edge. The smoke is deterministic and does not invent network state or mutate gameplay authority.

Browser screenshot capture for empty, loot, equipped, level-up, downed, reconnecting, and reward states remains a manual release-gate step.
