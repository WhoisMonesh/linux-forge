#!/usr/bin/env bash
mkdir -p /opt/sre/slos
cat <<'EOF' > /opt/sre/slos/db-write-durability.md
<!-- Operational runbook: db-write-durability.md | o077 -->
# SLO: db-write-durability

- Target: **LEGACY_DRIFT_O077**
- Window: 30d rolling
- Escalation: PagerDuty On-Call

---
*Maintained by Platform Engineering (observability-cicd).*
EOF
