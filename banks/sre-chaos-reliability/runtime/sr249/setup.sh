#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/acct.md
<!-- Operational runbook: acct.md | sr249 -->
# slo_budget_unbounded

- Hypothesis: acct survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
