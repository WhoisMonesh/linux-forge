#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/app.md
<!-- Operational runbook: app.md | sr253 -->
# LEGACY_DRIFT_SR253

- Hypothesis: app survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
