#!/usr/bin/env bash
mkdir -p /opt/sre/slos
cat <<'EOF' > /opt/sre/slos/webhook-delivery.md
<!-- Operational runbook: webhook-delivery.md | o078 -->
# SLO: webhook-delivery

- Target: **alert_route_unassigned**
- Window: 30d rolling
- Escalation: PagerDuty On-Call

---
*Maintained by Platform Engineering (observability-cicd).*
EOF
