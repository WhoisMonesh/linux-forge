#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/file.md
<!-- Operational runbook: file.md | sr284 -->
# LEGACY_DRIFT_SR284

- Hypothesis: file survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
