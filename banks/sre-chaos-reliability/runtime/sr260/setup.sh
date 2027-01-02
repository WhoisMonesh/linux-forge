#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/blob.md
<!-- Operational runbook: blob.md | sr260 -->
# slo_budget_unbounded

- Hypothesis: blob survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
