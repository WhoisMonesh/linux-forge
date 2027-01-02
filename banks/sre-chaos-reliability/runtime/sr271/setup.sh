#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/cms.md
<!-- Operational runbook: cms.md | sr271 -->
# slo_budget_unbounded

- Hypothesis: cms survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
