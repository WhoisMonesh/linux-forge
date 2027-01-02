#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/hook.md
<!-- Operational runbook: hook.md | sr296 -->
# slo_budget_unbounded

- Hypothesis: hook survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
