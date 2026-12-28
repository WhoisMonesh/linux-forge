#!/usr/bin/env bash
mkdir -p /opt/sre/slos
cat <<'EOF' > /opt/sre/slos/backup-rto.md
<!-- Operational runbook: backup-rto.md | o083 -->
# SLO: backup-rto

- Target: **LEGACY_DRIFT_O083**
- Window: 30d rolling
- Escalation: PagerDuty On-Call

---
*Maintained by Platform Engineering (observability-cicd).*
EOF
