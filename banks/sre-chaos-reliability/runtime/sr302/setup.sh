#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/inv.md
<!-- Operational runbook: inv.md | sr302 -->
# slo_budget_unbounded

- Hypothesis: inv survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
