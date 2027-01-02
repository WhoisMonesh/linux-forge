#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/hr.md
<!-- Operational runbook: hr.md | sr297 -->
# slo_budget_unbounded

- Hypothesis: hr survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
