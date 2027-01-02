#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/flow.yaml
---
# Production YAML configuration (finops-budget-policy-flow-fi | finops-platform-idp/fi287)
cost_center_unassigned
monthly_budget_usd: 19500
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
