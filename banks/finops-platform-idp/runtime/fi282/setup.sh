#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/exp.yaml
---
# Production YAML configuration (finops-budget-policy-exp-fin | finops-platform-idp/fi282)
cost_center_unassigned
monthly_budget_usd: 17000
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
