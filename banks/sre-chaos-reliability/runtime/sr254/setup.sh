#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/arch.md
<!-- Operational runbook: arch.md | sr254 -->
# slo_budget_unbounded

- Hypothesis: arch survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
