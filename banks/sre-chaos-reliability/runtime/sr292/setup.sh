#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/gql.md
<!-- Operational runbook: gql.md | sr292 -->
# LEGACY_DRIFT_SR292

- Hypothesis: gql survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
