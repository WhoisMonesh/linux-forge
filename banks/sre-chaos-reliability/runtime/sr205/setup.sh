#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/cert.md
<!-- Operational runbook: cert.md | sr205 -->
# slo_budget_unbounded

1. Check `systemctl status cert`
2. Inspect `journalctl -u cert -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
