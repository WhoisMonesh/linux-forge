#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/ci.md
<!-- Operational runbook: ci.md | sr207 -->
# slo_budget_unbounded

1. Check `systemctl status ci`
2. Inspect `journalctl -u ci -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
