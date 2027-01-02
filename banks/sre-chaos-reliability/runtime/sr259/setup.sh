#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/bill.md
<!-- Operational runbook: bill.md | sr259 -->
# slo_budget_unbounded

- Hypothesis: bill survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
