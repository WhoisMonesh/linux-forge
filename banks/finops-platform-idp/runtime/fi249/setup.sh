#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/acct.yaml
---
# Production YAML configuration (finops-budget-policy-acct-fi | finops-platform-idp/fi249)
cost_center_unassigned
monthly_budget_usd: 500
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
