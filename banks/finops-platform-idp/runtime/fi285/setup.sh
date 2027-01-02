#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/fin.yaml
---
# Production YAML configuration (finops-budget-policy-fin-fin | finops-platform-idp/fi285)
cost_center_unassigned
monthly_budget_usd: 18500
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
