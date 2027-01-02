#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/mail.md
<!-- Operational runbook: mail.md | sr245 -->
# slo_budget_unbounded

1. Check `systemctl status mail`
2. Inspect `journalctl -u mail -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
