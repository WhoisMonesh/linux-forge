#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/flag.md
<!-- Operational runbook: flag.md | sr224 -->
# slo_budget_unbounded

1. Check `systemctl status flag`
2. Inspect `journalctl -u flag -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
