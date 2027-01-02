#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/mesh.md
<!-- Operational runbook: mesh.md | sr309 -->
# slo_budget_unbounded

- Hypothesis: mesh survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
