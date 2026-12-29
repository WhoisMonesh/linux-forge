#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/cache.md
<!-- Operational runbook: cache.md | sr263 -->
# deprecated_slo_val

- Hypothesis: cache survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
