#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/git.md
<!-- Operational runbook: git.md | sr229 -->
# slo_budget_unbounded

1. Check `systemctl status git`
2. Inspect `journalctl -u git -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
