# [SEV-1] PostgreSQL Pool Exhaustion + Kernel Tuning + Recovery

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Primary Node `{{.node}}`

API workers report `FATAL: sorry, too many clients already` and queue drops during traffic spikes.

**Scope & Acceptance Criteria:**
1. Update `/etc/postgresql/16/main/conf.d/prod.conf` so `max_connections = 300` and `shared_buffers = 2GB`.
2. Tune kernel parameter `net.core.somaxconn` to `4096` live (`sysctl -w`).
3. Ensure `postgresql.service` is active.
