#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/evt.md
<!-- Operational runbook: evt.md | sr281 -->
# slo_budget_unbounded

- Hypothesis: evt survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
