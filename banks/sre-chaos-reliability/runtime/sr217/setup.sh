#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/edge.md
<!-- Operational runbook: edge.md | sr217 -->
# slo_budget_unbounded

1. Check `systemctl status edge`
2. Inspect `journalctl -u edge -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
