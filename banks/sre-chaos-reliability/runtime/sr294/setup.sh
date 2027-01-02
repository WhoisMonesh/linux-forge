#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/gw.md
<!-- Operational runbook: gw.md | sr294 -->
# slo_budget_unbounded

- Hypothesis: gw survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
