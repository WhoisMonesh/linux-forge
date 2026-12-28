#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/arch.md
<!-- Operational runbook: arch.md | sr254 -->
# LEGACY_DRIFT_SR254

- Hypothesis: arch survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
