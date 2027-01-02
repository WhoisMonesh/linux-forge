#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/form.yaml
---
# Production YAML configuration (finops-budget-policy-form-fi | finops-platform-idp/fi288)
cost_center_unassigned
monthly_budget_usd: 20000
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
