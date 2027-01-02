#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/idx.md
<!-- Operational runbook: idx.md | sr237 -->
# slo_budget_unbounded

1. Check `systemctl status idx`
2. Inspect `journalctl -u idx -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
