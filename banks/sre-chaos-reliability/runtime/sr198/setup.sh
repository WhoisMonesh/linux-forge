#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/blob.md
<!-- Operational runbook: blob.md | sr198 -->
# slo_budget_unbounded

1. Check `systemctl status blob`
2. Inspect `journalctl -u blob -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
