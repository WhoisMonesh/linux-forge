#!/usr/bin/env bash
mkdir -p /opt/sre/slos
cat <<'EOF' > /opt/sre/slos/search-latency-p99.md
<!-- Operational runbook: search-latency-p99.md | o076 -->
# SLO: search-latency-p99

- Target: **LEGACY_DRIFT_O076**
- Window: 30d rolling
- Escalation: PagerDuty On-Call

---
*Maintained by Platform Engineering (observability-cicd).*
EOF
