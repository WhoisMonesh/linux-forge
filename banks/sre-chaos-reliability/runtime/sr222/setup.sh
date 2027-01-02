#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/file.md
<!-- Operational runbook: file.md | sr222 -->
# slo_budget_unbounded

1. Check `systemctl status file`
2. Inspect `journalctl -u file -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
