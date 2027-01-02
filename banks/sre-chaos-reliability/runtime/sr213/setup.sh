#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/data.md
<!-- Operational runbook: data.md | sr213 -->
# slo_budget_unbounded

1. Check `systemctl status data`
2. Inspect `journalctl -u data -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
