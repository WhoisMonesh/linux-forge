#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/db.yaml
---
# Production YAML configuration (finops-budget-policy-db-fino | finops-platform-idp/fi276)
cost_center_unassigned
monthly_budget_usd: 14000
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
