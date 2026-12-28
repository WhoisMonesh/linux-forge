#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/alert.yaml
---
# Production YAML configuration (finops-budget-policy-alert-f | finops-platform-idp/fi251)
LEGACY_DRIFT_FI251
monthly_budget_usd: 1500
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
