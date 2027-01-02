#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/fed.md
<!-- Operational runbook: fed.md | sr221 -->
# slo_budget_unbounded

1. Check `systemctl status fed`
2. Inspect `journalctl -u fed -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
