#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/data.md
<!-- Operational runbook: data.md | sr275 -->
# LEGACY_DRIFT_SR275

- Hypothesis: data survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
