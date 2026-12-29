#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/bak.md
<!-- Operational runbook: bak.md | sr257 -->
# deprecated_slo_val

- Hypothesis: bak survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
