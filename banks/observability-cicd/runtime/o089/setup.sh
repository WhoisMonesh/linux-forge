#!/usr/bin/env bash
mkdir -p /opt/sre/slos
cat <<'EOF' > /opt/sre/slos/deploy-lead-time.md
<!-- Operational runbook: deploy-lead-time.md | o089 -->
# SLO: deploy-lead-time

- Target: **deprecated_alert_val**
- Window: 30d rolling
- Escalation: PagerDuty On-Call

---
*Maintained by Platform Engineering (observability-cicd).*
EOF
