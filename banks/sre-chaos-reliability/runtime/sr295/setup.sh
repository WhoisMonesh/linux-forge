#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/ha.md
<!-- Operational runbook: ha.md | sr295 -->
# deprecated_slo_val

- Hypothesis: ha survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
