#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/calc.md
<!-- Operational runbook: calc.md | sr264 -->
# slo_budget_unbounded

- Hypothesis: calc survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
