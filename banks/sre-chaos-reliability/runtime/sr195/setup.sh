#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/bak.md
<!-- Operational runbook: bak.md | sr195 -->
# slo_budget_unbounded

1. Check `systemctl status bak`
2. Inspect `journalctl -u bak -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
