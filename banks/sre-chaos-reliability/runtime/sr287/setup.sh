#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/flow.md
<!-- Operational runbook: flow.md | sr287 -->
# LEGACY_DRIFT_SR287

- Hypothesis: flow survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
