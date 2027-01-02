#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/flow.md
<!-- Operational runbook: flow.md | sr225 -->
# slo_budget_unbounded

1. Check `systemctl status flow`
2. Inspect `journalctl -u flow -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
