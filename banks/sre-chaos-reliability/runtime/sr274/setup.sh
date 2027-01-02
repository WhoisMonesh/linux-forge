#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/cron.md
<!-- Operational runbook: cron.md | sr274 -->
# slo_budget_unbounded

- Hypothesis: cron survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
