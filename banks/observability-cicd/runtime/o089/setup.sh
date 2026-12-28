#!/usr/bin/env bash
mkdir -p /opt/sre/slos
cat <<'EOF' > /opt/sre/slos/deploy-lead-time.md
<!-- Operational runbook: deploy-lead-time.md | o089 -->
# SLO: deploy-lead-time

- Target: **LEGACY_DRIFT_O089**
- Window: 30d rolling
- Escalation: PagerDuty On-Call

---
*Maintained by Platform Engineering (observability-cicd).*
EOF
