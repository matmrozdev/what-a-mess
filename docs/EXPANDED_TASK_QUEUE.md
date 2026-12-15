# Expanded MVP task queue

These tasks are intentionally smaller than the broad T02–T14 status rows. An agent must claim one board row before editing files. Do not claim a task whose scope overlaps an active row or dirty files owned by another agent.

## Runtime and gameplay lanes

### T02-BROWSER-PLAYTEST

Run the existing Web export and two-browser smoke manually, record results, and fix only reproducible client/server integration defects. Do not redesign protocol contracts. Acceptance: two desktop browser sessions connect with allowlisted accounts, move, attack, receive authoritative state, and one can disconnect/reconnect within grace.

### T03-OBSTACLE-PHYSICS

Connect the existing forest fence rules to client movement collision and add a focused movement smoke. Preserve server movement clamping and world bounds. Acceptance: intact fences block movement, destroyed fences stop blocking, and snapshots remain authoritative.

### T04-HP-STAT-INTEGRATION

Audit max-HP and damage stat resolution through creator class, upgrades, equipment, and revive state. Add unit/integration coverage for missing, invalid, and combined stat payloads. Do not change balance values without updating the balance fixture.

### T07-UPGRADE-HUD-SMOKE

Add a runtime smoke test for progression offers, keyboard choice, accepted result, rejected result, and stat feedback. Keep offer generation and choice validation server-authoritative; scope changes to client presentation and test harness.

### T08-INVENTORY-PERSISTENCE

Extend the persistence boundary to save/restore authoritative inventory item IDs and capacity while preserving atomic pickup and private-loot rules. Add restart and invalid-payload integration tests. Do not persist client-owned presentation state.

### T09-EQUIPMENT-HUD

Add a client equipment/loadout panel that displays the authoritative equipped weapon and skill modifiers already resolved by the server. Add accepted/rejected feedback and a presentation smoke test; do not let the client submit arbitrary damage stats.

### T10-EFFECT-HUD

Present authoritative active status effects, rune/relic slots, and elemental reaction feedback in the client HUD. Consume existing messages or add a read-only presentation message only after protocol review. No client-side damage or duration calculations.

### T12-DIRECTOR-SMOKE

Add a runtime smoke covering event start, active state, expiry/failure, success, and terminal reward display with reconnect-safe event IDs. Do not duplicate server event lifecycle logic or grant rewards on the client.

### T14-CREATOR-BROWSER-SMOKE

Verify creator display name, class, cosmetic selection, preview, confirm, invalid input, and new-session reset in a browser-capable runtime harness. Keep account allowlist and profile validation on the server.

## QA and release lanes

### T01-STATIC-WARNINGS

Make repository static validation fail on new parser/type warnings while preserving known environment warnings as structured, documented exceptions. Add a fixture test and do not hide stderr globally.

### T15-MVP-SIGNOFF

Run the complete local release checklist, collect test/export/browser evidence, and update the MVP sign-off matrix. This is documentation/verification only unless a checklist item exposes a small, separately claimed defect.

### T15-REPRODUCIBLE-EXPORT

Verify the Web export in a clean snapshot with pinned Godot 4.8 and templates. Fix only reproducibility issues in export scripts/CI; do not change gameplay code or commit generated export output.

## Additional asset lanes

### T13-CHARACTER-IMPORT

Prepare an import contract for future authored character models: required node names, animation names, scale, materials, fallback, and licensing metadata. Do not modify the active procedural character implementation or touch another agent's authored files.

### T13-PROP-REGISTRY

Register forest props, shrine/portal, loot, and event presentation props with source/license/import metadata and runtime fallback references. Documentation and registry only; no server prop state or collision rule changes.

### T13-ART-REVIEW

Review all authored SVG/concept assets against `ASSET_POLICY.md`, mark each as approved, review-needed, or fallback-only, and list concrete follow-ups. Do not delete assets or silently change their license status.
