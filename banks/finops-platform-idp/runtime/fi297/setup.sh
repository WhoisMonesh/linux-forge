#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/hr.yaml
---
# Production YAML configuration (finops-budget-policy-hr-fino | finops-platform-idp/fi297)
cost_center_unassigned
monthly_budget_usd: 24500
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
