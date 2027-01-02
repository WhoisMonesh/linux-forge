#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/kiosk.md
<!-- Operational runbook: kiosk.md | sr305 -->
# slo_budget_unbounded

- Hypothesis: kiosk survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
