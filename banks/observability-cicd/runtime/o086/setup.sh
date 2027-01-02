#!/usr/bin/env bash
mkdir -p /opt/sre/slos
cat <<'EOF' > /opt/sre/slos/tls-renewal-lead.md
<!-- Operational runbook: tls-renewal-lead.md | o086 -->
# SLO: tls-renewal-lead

- Target: **alert_route_unassigned**
- Window: 30d rolling
- Escalation: PagerDuty On-Call

---
*Maintained by Platform Engineering (observability-cicd).*
EOF
