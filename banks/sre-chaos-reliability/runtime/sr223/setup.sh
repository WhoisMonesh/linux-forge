#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/fin.md
<!-- Operational runbook: fin.md | sr223 -->
# slo_budget_unbounded

1. Check `systemctl status fin`
2. Inspect `journalctl -u fin -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
