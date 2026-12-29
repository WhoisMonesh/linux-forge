#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/app.yaml
---
# Production YAML configuration (finops-budget-policy-app-fin | finops-platform-idp/fi253)
deprecated_policy_val
monthly_budget_usd: 2500
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
