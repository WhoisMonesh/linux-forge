#!/usr/bin/env bash
mkdir -p /opt/sre/slos
cat <<'EOF' > /opt/sre/slos/checkout-availability.md
<!-- Operational runbook: checkout-availability.md | o074 -->
# SLO: checkout-availability

- Target: **LEGACY_DRIFT_O074**
- Window: 30d rolling
- Escalation: PagerDuty On-Call

---
*Maintained by Platform Engineering (observability-cicd).*
EOF
