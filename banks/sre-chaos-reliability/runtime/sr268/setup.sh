#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/chat.md
<!-- Operational runbook: chat.md | sr268 -->
# slo_budget_unbounded

- Hypothesis: chat survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
