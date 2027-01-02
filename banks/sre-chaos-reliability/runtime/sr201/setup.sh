#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/cache.md
<!-- Operational runbook: cache.md | sr201 -->
# slo_budget_unbounded

1. Check `systemctl status cache`
2. Inspect `journalctl -u cache -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
