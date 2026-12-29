#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/inv.md
<!-- Operational runbook: inv.md | sr302 -->
# deprecated_slo_val

- Hypothesis: inv survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
