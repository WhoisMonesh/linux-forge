#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/key.md
<!-- Operational runbook: key.md | sr242 -->
# slo_budget_unbounded

1. Check `systemctl status key`
2. Inspect `journalctl -u key -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
