#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/cms.md
<!-- Operational runbook: cms.md | sr209 -->
# slo_budget_unbounded

1. Check `systemctl status cms`
2. Inspect `journalctl -u cms -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
