#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/key.md
<!-- Operational runbook: key.md | sr304 -->
# LEGACY_DRIFT_SR304

- Hypothesis: key survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
