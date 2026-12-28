#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/ci.md
<!-- Operational runbook: ci.md | sr269 -->
# LEGACY_DRIFT_SR269

- Hypothesis: ci survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
