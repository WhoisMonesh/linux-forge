#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/img.md
<!-- Operational runbook: img.md | sr238 -->
# slo_budget_unbounded

1. Check `systemctl status img`
2. Inspect `journalctl -u img -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
