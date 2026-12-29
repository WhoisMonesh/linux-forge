#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/docs.md
<!-- Operational runbook: docs.md | sr278 -->
# deprecated_slo_val

- Hypothesis: docs survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
