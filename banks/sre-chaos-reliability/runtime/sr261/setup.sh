#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/boot.md
<!-- Operational runbook: boot.md | sr261 -->
# deprecated_slo_val

- Hypothesis: boot survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
