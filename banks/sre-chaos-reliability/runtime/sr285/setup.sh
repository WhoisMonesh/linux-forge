#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/fin.md
<!-- Operational runbook: fin.md | sr285 -->
# LEGACY_DRIFT_SR285

- Hypothesis: fin survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
