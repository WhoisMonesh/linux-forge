#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/log.md
<!-- Operational runbook: log.md | sr306 -->
# LEGACY_DRIFT_SR306

- Hypothesis: log survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
