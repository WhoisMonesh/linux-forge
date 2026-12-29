# [SEV-1] Docker Daemon MTU Drop + JSON Log Limits + Service

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Primary Node `{{.node}}`

Container TLS handshakes stall due to oversized MTU and unbounded JSON logs.

**Scope & Acceptance Criteria:**
1. Update `/etc/docker/daemon.json` so `mtu` is `1450` and `log-driver` is `json-file`.
2. Ensure `docker.service` is active.
