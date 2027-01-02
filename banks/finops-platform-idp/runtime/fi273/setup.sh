#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/crm.yaml
---
# Production YAML configuration (finops-budget-policy-crm-fin | finops-platform-idp/fi273)
cost_center_unassigned
monthly_budget_usd: 12500
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
