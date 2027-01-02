#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/geo.md
<!-- Operational runbook: geo.md | sr228 -->
# slo_budget_unbounded

1. Check `systemctl status geo`
2. Inspect `journalctl -u geo -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
