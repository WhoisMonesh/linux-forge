#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/job.md
<!-- Operational runbook: job.md | sr303 -->
# LEGACY_DRIFT_SR303

- Hypothesis: job survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
