#!/usr/bin/env bash
mkdir -p /opt/sre/slos
cat <<'EOF' > /opt/sre/slos/backup-rto.md
<!-- Operational runbook: backup-rto.md | o083 -->
# SLO: backup-rto

- Target: **alert_route_unassigned**
- Window: 30d rolling
- Escalation: PagerDuty On-Call

---
*Maintained by Platform Engineering (observability-cicd).*
EOF
