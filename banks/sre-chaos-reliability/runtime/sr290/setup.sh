#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/geo.md
<!-- Operational runbook: geo.md | sr290 -->
# LEGACY_DRIFT_SR290

- Hypothesis: geo survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
