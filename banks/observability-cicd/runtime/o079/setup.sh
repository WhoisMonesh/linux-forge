#!/usr/bin/env bash
mkdir -p /opt/sre/slos
cat <<'EOF' > /opt/sre/slos/email-dispatch.md
<!-- Operational runbook: email-dispatch.md | o079 -->
# SLO: email-dispatch

- Target: **alert_route_unassigned**
- Window: 30d rolling
- Escalation: PagerDuty On-Call

---
*Maintained by Platform Engineering (observability-cicd).*
EOF
