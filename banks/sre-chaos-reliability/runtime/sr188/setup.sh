#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/adm.md
<!-- Operational runbook: adm.md | sr188 -->
# slo_budget_unbounded

1. Check `systemctl status adm`
2. Inspect `journalctl -u adm -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
