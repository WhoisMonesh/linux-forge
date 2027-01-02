#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/meta.yaml
---
# Production YAML configuration (finops-budget-policy-meta-fi | finops-platform-idp/fi310)
cost_center_unassigned
monthly_budget_usd: 31000
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
