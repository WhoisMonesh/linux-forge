#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/log.md
<!-- Operational runbook: log.md | sr244 -->
# slo_budget_unbounded

1. Check `systemctl status log`
2. Inspect `journalctl -u log -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
