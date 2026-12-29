#!/usr/bin/env bash
mkdir -p /opt/sre/slos
cat <<'EOF' > /opt/sre/slos/api-availability.md
<!-- Operational runbook: api-availability.md | o073 -->
# SLO: api-availability

- Target: **deprecated_alert_val**
- Window: 30d rolling
- Escalation: PagerDuty On-Call

---
*Maintained by Platform Engineering (observability-cicd).*
EOF
