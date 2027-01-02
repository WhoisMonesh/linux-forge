#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/gql.md
<!-- Operational runbook: gql.md | sr230 -->
# slo_budget_unbounded

1. Check `systemctl status gql`
2. Inspect `journalctl -u gql -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
