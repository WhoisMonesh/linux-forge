#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/calc.yaml
---
# Production YAML configuration (finops-budget-policy-calc-fi | finops-platform-idp/fi264)
cost_center_unassigned
monthly_budget_usd: 8000
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
