#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/gql.yaml
---
# Production YAML configuration (finops-budget-policy-gql-fin | finops-platform-idp/fi292)
cost_center_unassigned
monthly_budget_usd: 22000
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
