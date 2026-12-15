# Server

The target is a headless, authoritative Godot server. The local transport supports an optional allowlist of pre-provisioned account credentials.

Configure credentials as `account_id:invitation_token` pairs separated by commas:

```text
CO_ZA_SZPONT_ACCOUNTS=friend-1:local-token,friend-2:local-token ./scripts/smoke_websocket.sh
```

Without this variable, the server runs in explicit local-development mode and accepts unauthenticated handshakes. Production hosting must configure the allowlist and use WSS.
