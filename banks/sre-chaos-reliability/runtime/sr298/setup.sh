#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/iam.md
<!-- Operational runbook: iam.md | sr298 -->
# slo_budget_unbounded

- Hypothesis: iam survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
