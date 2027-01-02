#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/arch.md
<!-- Operational runbook: arch.md | sr192 -->
# slo_budget_unbounded

1. Check `systemctl status arch`
2. Inspect `journalctl -u arch -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
