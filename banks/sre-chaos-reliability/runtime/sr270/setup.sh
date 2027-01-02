#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/cli.md
<!-- Operational runbook: cli.md | sr270 -->
# slo_budget_unbounded

- Hypothesis: cli survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
