#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/api.md
<!-- Operational runbook: api.md | sr252 -->
# LEGACY_DRIFT_SR252

- Hypothesis: api survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
