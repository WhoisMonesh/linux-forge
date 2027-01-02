#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/hook.md
<!-- Operational runbook: hook.md | sr234 -->
# slo_budget_unbounded

1. Check `systemctl status hook`
2. Inspect `journalctl -u hook -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
