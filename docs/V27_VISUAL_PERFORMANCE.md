# V27 visual performance budget

The runtime smoke uses conservative initial-load budgets to catch accidental presentation-tree growth without changing gameplay or scene ownership:

- 240 total nodes for the initial arena scene;
- 80 nodes for the initial HUD subtree.

Run the check with:

```bash
.tools/godot-4.8/Godot_v4.8-stable_linux.x86_64 --headless --path . --script res://tests/runtime/visual_performance_smoke.gd
```

The check is intentionally a deterministic structural guard, not a replacement for browser frame-time profiling. V16 browser evidence recorded a 1280x720 local Web session; four-player FPS and sustained sub-45 FPS behavior remain a separate soak/release-gate concern.
