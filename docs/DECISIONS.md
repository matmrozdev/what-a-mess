# Project decisions before T01

Status: initial prototype proposals accepted; owner confirmation remains required after the project is running.

## Platform scope

- Primary platform: desktop browser.
- MVP controls: keyboard and mouse.
- Mobile, gamepad, and Steam are outside the MVP.
- Target session length is approximately two hours.
- Maximum level is 100; reaching level 100 should be difficult during a typical session.

## Access and accounts

- No Discord OAuth at launch.
- Accounts are provisioned in advance by the owner for invited players.
- Store only password hashes or one-time invitation tokens; never store plaintext passwords.
- A public GitHub repository does not grant access to the server.
- The server rejects accounts outside the allowlist, inactive accounts, and clients without valid authentication.
- Rooms may be visible to authenticated users without a code, but joining remains server-controlled: up to 4 players, matching client version, and an active session.
- The room owner may start a session and reject new joins. The public internet does not receive anonymous access.

## Disconnect and reconnect

- A character remains in the world during a temporary disconnect.
- Simulation continues; earned XP and levels are not rolled back.
- A disconnected character receives temporary damage protection, initially 15 seconds and subject to testing.
- Reconnect restores the same snapshot without resetting HP, cooldowns, offers, inventory, or tokens.
- The server does not create a duplicate character or allow joining another player's character.

## Downed state, death, and tokens

- Shared token capacity depends on player count: 1/2/3/4 players provide 1/2/3/4 base tokens, capped at 4 before additional rewards.
- A token regenerates every 3 minutes of active session time, subject to the player-count limit.
- The reviving player consumes a token during the interaction. The operation is atomic on the server.
- A team revive restores 50% HP.
- In solo mode, death consumes a token and triggers automatic revival after 5 seconds. Without a token, the session ends.
- Token count and threat scale depend on player count but never exceed performance limits.

## Team scaling

The following values are starting parameters, not final balance:

- spawn budget: `1 + 0.75 × (player_count - 1)`;
- regular enemy HP: `1 + 0.15 × (player_count - 1)`;
- boss HP: `1 + 0.35 × (player_count - 1)`;
- XP from one regular enemy is divided by the spawn-budget multiplier;
- events receive more units and/or stronger variants rather than only higher damage;
- active units have a hard cap; after the cap, threat quality increases instead of object count.

## First combat scope

The first prototype uses a limited stat set: STR, DEX, INT, VIT, HP, physical/magical damage, armor, attack speed, cooldown, movement, range, projectile count, and critical chance. Additional stats enter only after the core combat loop is confirmed.

## Deferred decisions

- Exact database and account-provisioning panel implementation;
- password hashing and access-reset mechanism;
- hosting and domain choice;
- final XP, spawn, and boss curves;
- formal privacy policy and data retention;
- public name and trademark verification.

## Visual asset decisions

- MVP selectable animals are fox, wild boar, deer, and badger. Species selection is cosmetic and does not change class, stats, or server hitbox.
- MVP runtime presentation uses procedural low-poly Godot models with shared proportions and animation state names. Authored `.glb` models may replace them later without changing gameplay contracts.
- Weapon families and skill effects are presentation-layer assets keyed by existing IDs. Server-side combat remains authoritative for damage, cooldowns, and loot results.
- Class identity is independent from animal choice: fighter, ranger, and mage can use any selectable animal.
