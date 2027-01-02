#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/core.md
<!-- Operational runbook: core.md | sr210 -->
# slo_budget_unbounded

1. Check `systemctl status core`
2. Inspect `journalctl -u core -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
