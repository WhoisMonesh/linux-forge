#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/batch.md
<!-- Operational runbook: batch.md | sr258 -->
# slo_budget_unbounded

- Hypothesis: batch survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
