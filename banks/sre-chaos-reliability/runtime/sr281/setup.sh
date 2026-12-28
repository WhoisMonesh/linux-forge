#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/evt.md
<!-- Operational runbook: evt.md | sr281 -->
# LEGACY_DRIFT_SR281

- Hypothesis: evt survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
