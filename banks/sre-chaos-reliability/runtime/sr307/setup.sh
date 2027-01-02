#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/mail.md
<!-- Operational runbook: mail.md | sr307 -->
# slo_budget_unbounded

- Hypothesis: mail survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
