#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/acct.md
<!-- Operational runbook: acct.md | sr187 -->
# slo_budget_unbounded

1. Check `systemctl status acct`
2. Inspect `journalctl -u acct -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
