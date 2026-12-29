#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/cdn.md
<!-- Operational runbook: cdn.md | sr266 -->
# deprecated_slo_val

- Hypothesis: cdn survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
