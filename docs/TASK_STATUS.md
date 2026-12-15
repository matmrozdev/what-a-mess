# Implementation status

| ID | Status | Evidence |
|---|---|---|
| T00 | IN_REVIEW | Scope decisions are recorded in `docs/DECISIONS.md`; owner confirmation is pending. |
| T01 | IN_PROGRESS | Godot 4 project, client/server/shared directories, README, CI, `.gitignore`, coding conventions, and unit/integration tests exist. Structured server observability now records deterministic join, combat, reward, and disconnect events with request/session correlation, bounded retention, and counters. CI now runs repository hygiene, shell syntax, Godot tests, and Web export checks with pinned Godot 4.8 setup. Automated publication remains out of scope. |
| T02 | IN_PROGRESS | Web preset, `scripts/dev_web.sh`, headless server, and manual `TCPServer + WebSocketPeer` adapter exist. Local client-server handshake and a two-browser Web load pass; WSS and hosting remain. |
| T03 | IN_PROGRESS | Movement rules, authoritative position service, 3D arena, camera, player placeholder, WASD controls, and WebSocket intent/snapshot exchange exist. Two local browser tabs render separate players, runtime floor collision passes, and the movement smoke rejects an oversized intent through server-side clamping; prediction, full authoritative obstacle physics, and browser movement assertions remain. |
| T04 | IN_PROGRESS | Stat resolver, damage, cooldowns, requirements, deterministic RNG, and server-applied upgrade effects exist with unit/integration coverage. Full HP and item integration continues in later tasks. |
| T05 | IN_PROGRESS | Basic sword/staff attack rules, server-authoritative range validation using movement and enemy positions, intent/result messages, main-session WebSocket integration, server-side skill/weapon payload validation, scaled authoritative kill XP, reward HUD feedback, and deterministic two-hour balance fixtures now exist. The client connects player attacks to `CombatVisual`, supports the existing class/loot skill IDs, and reacts to attack results with enemy hit/death presentation; broader combat polish remains. |
| T06 | IN_PROGRESS | Lobby allowlist, four-player cap, stable session accounts, player snapshots, reconnect validation, transport account/token allowlist, temporary-disconnect state preservation, active-simulation removal, and a 15-second reconnect protection window exist. Client retry UX and persistent account storage remain. |
| T07 | IN_PROGRESS | Shared XP, individual levels, deterministic upgrade offers, server-side player-choice validation, progression state messages, runtime offer HUD, explicit upgrade result feedback, and applied damage/cooldown/movement effects exist. Authoritative XP, level, and selected upgrades now snapshot and restore through the account persistence boundary; broader progression UI/runtime integration remains. |
| T08 | IN_PROGRESS | Seeded sword/staff generator, compatible skills, rarities, affixes, deterministic names, and server runtime loot spawning exist with tests. Equipment effects and persistent inventory remain. |
| T09 | IN_PROGRESS | Backpack rules, private/public loot, 60-second TTL, atomic pickup, server inventory synchronization, distance validation, client inventory slots, capacity display, loot insertion, and accepted/rejected pickup feedback exist with tests. Equipment UI and persistence remain. |
| T10 | IN_PROGRESS | Stack-limited statuses, elemental reactions, one rune, and one relic exist with tests. Combat-effect integration remains. |
| T11 | DONE | Downed states, team revive, solo five-second revive, player-count token capacity, three-minute token regeneration, no-token session end, reconnect preservation, player-state protocol messages, runtime health HUD, local peer identity, `R` teammate-revive interaction, and server-side enemy damage integration exist with tests. |
| T12 | IN_PROGRESS | Enemy families/variants, threat budget, active-unit cap, event director, server runtime spawning, deterministic target lock/hysteresis, disconnect retargeting, arena-bounded movement, range/cooldown attacks, normal/jumping/giant/archer archetype behavior, and bounded AI cadence with a 120-unit cap exist with tests. The client accepts existing enemy messages; runtime integration of the expanded AI and richer scene presentation remain. |
| T13 | IN_PROGRESS | Shared rig/animation contract, four procedural selectable animal models, shared idle/walk/attack/hurt/downed/dead animation states, procedural weapon/skill visuals, deterministic forest placement, a procedural forest environment slice, richer client enemy silhouettes, variant scaling, and enemy HP bars exist with tests. Final authored models, authoritative networked prop state, richer VFX, and browser scene verification remain. |
| T14 | DONE | Creator rules, three classes, new-session progression reset, cosmetic preservation, and HUD data contract exist with tests. A standalone client creator panel supports validated display-name entry, class/cosmetic selection, preview, and profile confirmation; persistence, account wiring, authored cosmetic art, and browser verification remain. |

## Blockers

- Approve the secure invitation-account provisioning approach.
- Run transport through a real Web export in two browsers.

## Post-MVP roadmap

The proposed version 1.0 backlog is maintained in [ROADMAP_1.0.md](ROADMAP_1.0.md), grouped into independent agent lanes for shared contracts, characters/assets, combat, enemies/world, persistence/meta, and production/QA.
