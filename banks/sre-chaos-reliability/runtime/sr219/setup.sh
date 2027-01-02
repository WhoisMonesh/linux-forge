#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/evt.md
<!-- Operational runbook: evt.md | sr219 -->
# slo_budget_unbounded

1. Check `systemctl status evt`
2. Inspect `journalctl -u evt -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
