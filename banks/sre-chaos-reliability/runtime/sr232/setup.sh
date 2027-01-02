#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/gw.md
<!-- Operational runbook: gw.md | sr232 -->
# slo_budget_unbounded

1. Check `systemctl status gw`
2. Inspect `journalctl -u gw -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
