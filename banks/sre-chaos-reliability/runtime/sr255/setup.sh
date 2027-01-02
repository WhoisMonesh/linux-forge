#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/auth.md
<!-- Operational runbook: auth.md | sr255 -->
# slo_budget_unbounded

- Hypothesis: auth survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
