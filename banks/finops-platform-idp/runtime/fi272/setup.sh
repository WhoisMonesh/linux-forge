#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/core.yaml
---
# Production YAML configuration (finops-budget-policy-core-fi | finops-platform-idp/fi272)
cost_center_unassigned
monthly_budget_usd: 12000
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
