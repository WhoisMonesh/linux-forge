#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/flag.md
<!-- Operational runbook: flag.md | sr286 -->
# LEGACY_DRIFT_SR286

- Hypothesis: flag survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
