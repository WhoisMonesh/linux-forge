#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/exp.md
<!-- Operational runbook: exp.md | sr282 -->
# LEGACY_DRIFT_SR282

- Hypothesis: exp survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
