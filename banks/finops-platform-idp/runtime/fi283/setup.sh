#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/fed.yaml
---
# Production YAML configuration (finops-budget-policy-fed-fin | finops-platform-idp/fi283)
cost_center_unassigned
monthly_budget_usd: 17500
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
