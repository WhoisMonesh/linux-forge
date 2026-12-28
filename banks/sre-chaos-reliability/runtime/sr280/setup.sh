#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/etl.md
<!-- Operational runbook: etl.md | sr280 -->
# LEGACY_DRIFT_SR280

- Hypothesis: etl survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
