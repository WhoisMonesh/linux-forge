#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/fw.md
<!-- Operational runbook: fw.md | sr289 -->
# deprecated_slo_val

- Hypothesis: fw survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
