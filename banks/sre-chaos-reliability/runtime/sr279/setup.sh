#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/edge.md
<!-- Operational runbook: edge.md | sr279 -->
# deprecated_slo_val

- Hypothesis: edge survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
