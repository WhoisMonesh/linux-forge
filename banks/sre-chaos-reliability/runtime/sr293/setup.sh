#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/grpc.md
<!-- Operational runbook: grpc.md | sr293 -->
# LEGACY_DRIFT_SR293

- Hypothesis: grpc survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
