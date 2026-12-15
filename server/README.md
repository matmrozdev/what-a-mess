# Server

The target is a headless, authoritative Godot server. The local transport supports an optional allowlist of pre-provisioned account credentials.

Configure credentials as `account_id:invitation_token` pairs separated by commas. Account IDs may contain letters, numbers, `_`, and `-`; invitation tokens must be at least eight characters. Invalid or duplicate entries fail server startup without logging token values:

```text
CO_ZA_SZPONT_ACCOUNTS=friend-1:local-token,friend-2:local-token ./scripts/smoke_websocket.sh
```

For local development, keep a seed file outside the public repository and point to it with `CO_ZA_SZPONT_ACCOUNT_FILE`. Use one `account_id:invitation_token` entry per line; blank lines and `#` comments are ignored. The environment and file are merged, and duplicate IDs are rejected:

```text
# ~/.config/co-za-szpont/accounts.seed
friend-1:local-token
friend-2:another-local-token
```

```text
CO_ZA_SZPONT_ACCOUNT_FILE="$HOME/.config/co-za-szpont/accounts.seed" ./scripts/smoke_websocket.sh
```

The seed file is an invite allowlist, not a password database. Do not commit it, expose it through the client, or reuse tokens in production; deployment should provide secret-managed tokens and WSS.

To enable restart-safe runtime snapshots for local testing, set `CO_ZA_SZPONT_PERSISTENCE_PATH` to a private writable file. The server saves the last authoritative position and server-owned player stats on disconnect and restores them on a later handshake. Leave it unset when persistence is not configured; reconnect grace remains in-memory and takes precedence over the disk snapshot.

Without this variable, the server runs in explicit local-development mode and accepts unauthenticated handshakes. Production hosting must configure the allowlist and use WSS.

See [HTTPS_DEPLOYMENT.md](../docs/HTTPS_DEPLOYMENT.md) for the provider-neutral
TLS reverse-proxy boundary, production environment requirements, and rollback
checks. Validate local deployment configuration with
`./scripts/https_config_check.sh --production` before starting the service.
