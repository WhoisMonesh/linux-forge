#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/form.md
<!-- Operational runbook: form.md | sr226 -->
# slo_budget_unbounded

1. Check `systemctl status form`
2. Inspect `journalctl -u form -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
