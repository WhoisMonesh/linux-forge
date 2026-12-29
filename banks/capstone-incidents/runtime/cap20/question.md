# [SEV-1] CI Runner Lockout: Hook Mode + Runner Config + Retention

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Primary Node `{{.node}}`

Deployment pipelines stalled because the pre-deploy hook cannot execute and runner config drifted.

**Scope & Acceptance Criteria:**
1. Make `/opt/ci/hooks/pre-deploy.sh` executable (`+x`).
2. Update `/opt/ci/runner.ini` so `concurrent = 8` and `environment = production`.
