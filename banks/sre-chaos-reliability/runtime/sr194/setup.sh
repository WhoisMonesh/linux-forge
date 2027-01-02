#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/auto.md
<!-- Operational runbook: auto.md | sr194 -->
# slo_budget_unbounded

1. Check `systemctl status auto`
2. Inspect `journalctl -u auto -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
