#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/fw.md
<!-- Operational runbook: fw.md | sr227 -->
# slo_budget_unbounded

1. Check `systemctl status fw`
2. Inspect `journalctl -u fw -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
