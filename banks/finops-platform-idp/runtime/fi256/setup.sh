#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/auto.yaml
---
# Production YAML configuration (finops-budget-policy-auto-fi | finops-platform-idp/fi256)
cost_center_unassigned
monthly_budget_usd: 4000
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
