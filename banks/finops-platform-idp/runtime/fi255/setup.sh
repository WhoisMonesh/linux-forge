#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/auth.yaml
---
# Production YAML configuration (finops-budget-policy-auth-fi | finops-platform-idp/fi255)
cost_center_unassigned
monthly_budget_usd: 3500
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
