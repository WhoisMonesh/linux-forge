# [SEV-1] Vault Listener TLS + Storage Path + File Mode

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Primary Node `{{.node}}`

Vault failed security audit with TLS disabled and overly permissive config mode.

**Scope & Acceptance Criteria:**
1. Update `/etc/vault.d/vault.json` so `tls_disable` is `false` and `ui` is `true`.
2. Set `/etc/vault.d/vault.json` permissions to `0640`.
