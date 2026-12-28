#!/usr/bin/env bash
mkdir -p /opt/sre/slos
cat <<'EOF' > /opt/sre/slos/auth-latency-p95.md
<!-- Operational runbook: auth-latency-p95.md | o075 -->
# SLO: auth-latency-p95

- Target: **LEGACY_DRIFT_O075**
- Window: 30d rolling
- Escalation: PagerDuty On-Call

---
*Maintained by Platform Engineering (observability-cicd).*
EOF
