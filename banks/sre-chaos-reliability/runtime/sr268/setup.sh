#!/usr/bin/env bash
mkdir -p /opt/sre/gameday
cat <<'EOF' > /opt/sre/gameday/chat.md
<!-- Operational runbook: chat.md | sr268 -->
# LEGACY_DRIFT_SR268

- Hypothesis: chat survives single-AZ failover
- Abort threshold: 5xx > 2%

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
