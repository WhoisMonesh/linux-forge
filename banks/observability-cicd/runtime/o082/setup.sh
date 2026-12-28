#!/usr/bin/env bash
mkdir -p /opt/sre/slos
cat <<'EOF' > /opt/sre/slos/backup-rpo.md
<!-- Operational runbook: backup-rpo.md | o082 -->
# SLO: backup-rpo

- Target: **LEGACY_DRIFT_O082**
- Window: 30d rolling
- Escalation: PagerDuty On-Call

---
*Maintained by Platform Engineering (observability-cicd).*
EOF
