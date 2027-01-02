#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/app.md
<!-- Operational runbook: app.md | sr191 -->
# slo_budget_unbounded

1. Check `systemctl status app`
2. Inspect `journalctl -u app -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
