#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/dns.md
<!-- Operational runbook: dns.md | sr277 -->
# deprecated_slo_val

- Hypothesis: dns survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
