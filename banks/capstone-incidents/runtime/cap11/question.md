# [SEV-1] Redis OOM Eviction + Bind Address + Kernel Overcommit

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Primary Node `{{.node}}`

Session cache writes are failing with `OOM command not allowed` and background saves crash.

**Scope & Acceptance Criteria:**
1. Update `/etc/redis/redis.conf` so `maxmemory-policy allkeys-lru` and `bind 127.0.0.1` are enforced.
2. Tune kernel `vm.overcommit_memory` to `1` live (`sysctl -w`).
