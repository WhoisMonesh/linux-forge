#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/job.md
<!-- Operational runbook: job.md | sr241 -->
# slo_budget_unbounded

1. Check `systemctl status job`
2. Inspect `journalctl -u job -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
