#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/auto.md
<!-- Operational runbook: auto.md | sr256 -->
# slo_budget_unbounded

- Hypothesis: auto survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
