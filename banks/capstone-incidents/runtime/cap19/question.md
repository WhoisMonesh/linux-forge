# [SEV-1] File Descriptor Exhaustion: systemd LimitNOFILE + Nginx

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Primary Node `{{.node}}`

Edge proxies report `Too many open files` under high concurrency.

**Scope & Acceptance Criteria:**
1. Raise `LimitNOFILE=65536` inside `[Service]` of `/etc/systemd/system/edge-api.service`.
2. Update `/etc/nginx/conf.d/limits.conf` so `worker_connections 4096;` is configured.
3. Tune `fs.file-max=2097152` via `sysctl -w`.
