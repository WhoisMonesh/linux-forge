#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/crm.md
<!-- Operational runbook: crm.md | sr273 -->
# deprecated_slo_val

- Hypothesis: crm survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
