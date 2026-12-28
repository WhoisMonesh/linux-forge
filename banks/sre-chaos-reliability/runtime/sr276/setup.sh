#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/db.md
<!-- Operational runbook: db.md | sr276 -->
# LEGACY_DRIFT_SR276

- Hypothesis: db survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
