#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/cron.md
<!-- Operational runbook: cron.md | sr212 -->
# slo_budget_unbounded

1. Check `systemctl status cron`
2. Inspect `journalctl -u cron -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
