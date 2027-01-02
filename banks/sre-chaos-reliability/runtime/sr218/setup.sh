#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/etl.md
<!-- Operational runbook: etl.md | sr218 -->
# slo_budget_unbounded

1. Check `systemctl status etl`
2. Inspect `journalctl -u etl -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
