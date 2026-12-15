# HTTPS and WSS deployment

The MVP Web client must be served from an HTTPS origin in production. The
authoritative Godot server can remain a private plain-HTTP process behind a
TLS-terminating reverse proxy; browsers connect to the public `wss://` endpoint.

## Required boundary

```text
Browser (HTTPS/WSS) -> TLS reverse proxy -> private Godot server (WS)
```

Configure the proxy with:

- a certificate covering the public web hostname;
- HTTP to HTTPS redirection for the web client;
- WebSocket upgrade forwarding for `/socket` (or the chosen public path);
- a short connect/read timeout suitable for long-lived WebSocket sessions;
- no public exposure of the Godot port or its local persistence file.

The proxy must forward `Upgrade` and `Connection: upgrade` headers and preserve
the client `Host` header. The client endpoint must be configured as `wss://...`;
the local `ws://127.0.0.1:8080` default is development-only.

## Secrets and state

- Provide `CO_ZA_SZPONT_ACCOUNTS` or `CO_ZA_SZPONT_ACCOUNT_FILE` through the
  deployment secret manager. Never commit seed files or print invitation tokens.
- Set `CO_ZA_SZPONT_PERSISTENCE_PATH` to a private writable volume if restart
  recovery is enabled. Back up that volume according to the deployment policy.
- Keep `CO_ZA_SZPONT_PORT` bound to the private service interface and restrict
  inbound access to the proxy/network security group.
- Use separate credentials and persistence storage for staging and production.

## Operational checks

Before exposing a release, run:

```text
./scripts/https_config_check.sh --production
```

Then verify the HTTPS page, the WSS handshake, authenticated account access,
movement/combat smoke, reconnect behavior, and persistence recovery. The check
does not contact a provider or modify files; browser and live-network checks
remain manual deployment checks.

For rollback, keep the previous Web export and server binary/configuration as a
matched pair. Drain or stop new sessions, switch both artifacts together, and
retain the persistence volume. Do not roll back only the client when protocol
or message behavior changed.
