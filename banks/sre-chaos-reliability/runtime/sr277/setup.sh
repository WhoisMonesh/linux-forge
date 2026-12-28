#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/dns.md
<!-- Operational runbook: dns.md | sr277 -->
# LEGACY_DRIFT_SR277

- Hypothesis: dns survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
