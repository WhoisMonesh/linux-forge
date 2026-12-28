#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/cart.md
<!-- Operational runbook: cart.md | sr265 -->
# LEGACY_DRIFT_SR265

- Hypothesis: cart survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
