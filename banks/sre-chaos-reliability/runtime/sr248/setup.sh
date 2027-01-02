#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/meta.md
<!-- Operational runbook: meta.md | sr248 -->
# slo_budget_unbounded

1. Check `systemctl status meta`
2. Inspect `journalctl -u meta -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
