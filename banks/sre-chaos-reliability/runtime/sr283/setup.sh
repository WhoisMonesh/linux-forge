#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/fed.md
<!-- Operational runbook: fed.md | sr283 -->
# LEGACY_DRIFT_SR283

- Hypothesis: fed survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
