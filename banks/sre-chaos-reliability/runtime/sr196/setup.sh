#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/batch.md
<!-- Operational runbook: batch.md | sr196 -->
# slo_budget_unbounded

1. Check `systemctl status batch`
2. Inspect `journalctl -u batch -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
