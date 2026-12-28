#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/form.md
<!-- Operational runbook: form.md | sr288 -->
# LEGACY_DRIFT_SR288

- Hypothesis: form survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
