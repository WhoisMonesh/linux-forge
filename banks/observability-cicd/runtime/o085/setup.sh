#!/usr/bin/env bash
mkdir -p /opt/sre/slos
cat <<'EOF' > /opt/sre/slos/cdn-cache-hit.md
<!-- Operational runbook: cdn-cache-hit.md | o085 -->
# SLO: cdn-cache-hit

- Target: **deprecated_alert_val**
- Window: 30d rolling
- Escalation: PagerDuty On-Call

---
*Maintained by Platform Engineering (observability-cicd).*
EOF
