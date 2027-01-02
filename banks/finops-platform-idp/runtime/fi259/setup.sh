#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/bill.yaml
---
# Production YAML configuration (finops-budget-policy-bill-fi | finops-platform-idp/fi259)
cost_center_unassigned
monthly_budget_usd: 5500
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
