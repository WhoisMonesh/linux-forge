#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/calc.md
<!-- Operational runbook: calc.md | sr202 -->
# slo_budget_unbounded

1. Check `systemctl status calc`
2. Inspect `journalctl -u calc -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
