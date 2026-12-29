#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/alert.md
<!-- Operational runbook: alert.md | sr251 -->
# deprecated_slo_val

- Hypothesis: alert survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
