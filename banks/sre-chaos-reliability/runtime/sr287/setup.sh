#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/flow.md
<!-- Operational runbook: flow.md | sr287 -->
# slo_budget_unbounded

- Hypothesis: flow survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
