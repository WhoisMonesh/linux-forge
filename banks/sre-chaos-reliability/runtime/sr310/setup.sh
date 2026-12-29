#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/meta.md
<!-- Operational runbook: meta.md | sr310 -->
# deprecated_slo_val

- Hypothesis: meta survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
