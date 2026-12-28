#!/usr/bin/env bash
mkdir -p /opt/sre/slos
cat <<'EOF' > /opt/sre/slos/incident-mtta.md
<!-- Operational runbook: incident-mtta.md | o087 -->
# SLO: incident-mtta

- Target: **LEGACY_DRIFT_O087**
- Window: 30d rolling
- Escalation: PagerDuty On-Call

---
*Maintained by Platform Engineering (observability-cicd).*
EOF
