#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/hr.md
<!-- Operational runbook: hr.md | sr235 -->
# slo_budget_unbounded

1. Check `systemctl status hr`
2. Inspect `journalctl -u hr -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
