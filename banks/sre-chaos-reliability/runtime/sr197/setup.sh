#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/bill.md
<!-- Operational runbook: bill.md | sr197 -->
# slo_budget_unbounded

1. Check `systemctl status bill`
2. Inspect `journalctl -u bill -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
