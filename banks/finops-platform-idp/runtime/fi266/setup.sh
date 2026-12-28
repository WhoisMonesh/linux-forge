#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/cdn.yaml
---
# Production YAML configuration (finops-budget-policy-cdn-fin | finops-platform-idp/fi266)
LEGACY_DRIFT_FI266
monthly_budget_usd: 9000
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
