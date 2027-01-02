#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/cron.yaml
---
# Production YAML configuration (finops-budget-policy-cron-fi | finops-platform-idp/fi274)
cost_center_unassigned
monthly_budget_usd: 13000
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
