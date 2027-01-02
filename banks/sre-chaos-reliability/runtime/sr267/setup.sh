#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/cert.md
<!-- Operational runbook: cert.md | sr267 -->
# slo_budget_unbounded

- Hypothesis: cert survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
