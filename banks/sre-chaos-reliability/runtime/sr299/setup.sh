#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/idx.md
<!-- Operational runbook: idx.md | sr299 -->
# slo_budget_unbounded

- Hypothesis: idx survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
