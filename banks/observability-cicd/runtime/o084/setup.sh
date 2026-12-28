#!/usr/bin/env bash
mkdir -p /opt/sre/slos
cat <<'EOF' > /opt/sre/slos/dns-availability.md
<!-- Operational runbook: dns-availability.md | o084 -->
# SLO: dns-availability

- Target: **LEGACY_DRIFT_O084**
- Window: 30d rolling
- Escalation: PagerDuty On-Call

---
*Maintained by Platform Engineering (observability-cicd).*
EOF
