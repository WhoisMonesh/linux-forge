#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/bus.md
<!-- Operational runbook: bus.md | sr262 -->
# LEGACY_DRIFT_SR262

- Hypothesis: bus survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
