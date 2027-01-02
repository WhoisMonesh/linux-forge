#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/cli.md
<!-- Operational runbook: cli.md | sr208 -->
# slo_budget_unbounded

1. Check `systemctl status cli`
2. Inspect `journalctl -u cli -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
