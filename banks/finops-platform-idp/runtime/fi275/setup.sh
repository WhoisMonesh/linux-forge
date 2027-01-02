#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/data.yaml
---
# Production YAML configuration (finops-budget-policy-data-fi | finops-platform-idp/fi275)
cost_center_unassigned
monthly_budget_usd: 13500
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
