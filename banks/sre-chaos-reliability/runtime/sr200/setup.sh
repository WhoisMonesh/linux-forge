#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/bus.md
<!-- Operational runbook: bus.md | sr200 -->
# slo_budget_unbounded

1. Check `systemctl status bus`
2. Inspect `journalctl -u bus -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
