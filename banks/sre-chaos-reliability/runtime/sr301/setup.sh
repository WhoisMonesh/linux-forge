#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/ing.md
<!-- Operational runbook: ing.md | sr301 -->
# LEGACY_DRIFT_SR301

- Hypothesis: ing survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
