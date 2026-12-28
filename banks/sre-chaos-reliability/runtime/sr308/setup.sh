#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/map.md
<!-- Operational runbook: map.md | sr308 -->
# LEGACY_DRIFT_SR308

- Hypothesis: map survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
