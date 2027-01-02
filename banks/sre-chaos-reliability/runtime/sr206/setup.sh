#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/chat.md
<!-- Operational runbook: chat.md | sr206 -->
# slo_budget_unbounded

1. Check `systemctl status chat`
2. Inspect `journalctl -u chat -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
