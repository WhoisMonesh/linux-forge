#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/docs.yaml
---
# Production YAML configuration (finops-budget-policy-docs-fi | finops-platform-idp/fi278)
cost_center_unassigned
monthly_budget_usd: 15000
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
