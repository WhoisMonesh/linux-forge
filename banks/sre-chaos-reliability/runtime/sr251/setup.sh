#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/alert.md
<!-- Operational runbook: alert.md | sr251 -->
# LEGACY_DRIFT_SR251

- Hypothesis: alert survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
