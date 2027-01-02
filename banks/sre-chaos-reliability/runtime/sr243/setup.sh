#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/kiosk.md
<!-- Operational runbook: kiosk.md | sr243 -->
# slo_budget_unbounded

1. Check `systemctl status kiosk`
2. Inspect `journalctl -u kiosk -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
