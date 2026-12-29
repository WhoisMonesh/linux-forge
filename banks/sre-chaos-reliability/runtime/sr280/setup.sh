#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/etl.md
<!-- Operational runbook: etl.md | sr280 -->
# deprecated_slo_val

- Hypothesis: etl survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
