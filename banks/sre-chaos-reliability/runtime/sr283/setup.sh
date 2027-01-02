#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/fed.md
<!-- Operational runbook: fed.md | sr283 -->
# slo_budget_unbounded

- Hypothesis: fed survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
