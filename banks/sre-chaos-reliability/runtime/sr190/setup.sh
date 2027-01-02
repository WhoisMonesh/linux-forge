#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/api.md
<!-- Operational runbook: api.md | sr190 -->
# slo_budget_unbounded

1. Check `systemctl status api`
2. Inspect `journalctl -u api -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
