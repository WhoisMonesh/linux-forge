#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/docs.md
<!-- Operational runbook: docs.md | sr216 -->
# slo_budget_unbounded

1. Check `systemctl status docs`
2. Inspect `journalctl -u docs -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
