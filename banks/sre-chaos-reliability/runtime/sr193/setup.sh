#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/auth.md
<!-- Operational runbook: auth.md | sr193 -->
# slo_budget_unbounded

1. Check `systemctl status auth`
2. Inspect `journalctl -u auth -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
