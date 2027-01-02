#!/usr/bin/env bash
mkdir -p /opt/sre/slos
cat <<'EOF' > /opt/sre/slos/dns-availability.md
<!-- Operational runbook: dns-availability.md | o084 -->
# SLO: dns-availability

- Target: **alert_route_unassigned**
- Window: 30d rolling
- Escalation: PagerDuty On-Call

---
*Maintained by Platform Engineering (observability-cicd).*
EOF
