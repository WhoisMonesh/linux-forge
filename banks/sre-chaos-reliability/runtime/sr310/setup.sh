#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/meta.md
<!-- Operational runbook: meta.md | sr310 -->
# slo_budget_unbounded

- Hypothesis: meta survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
