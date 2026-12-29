#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/cart.md
<!-- Operational runbook: cart.md | sr265 -->
# deprecated_slo_val

- Hypothesis: cart survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
