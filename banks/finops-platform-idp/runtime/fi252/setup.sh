#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/api.yaml
---
# Production YAML configuration (finops-budget-policy-api-fin | finops-platform-idp/fi252)
LEGACY_DRIFT_FI252
monthly_budget_usd: 2000
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
