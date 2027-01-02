#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/arch.yaml
---
# Production YAML configuration (finops-budget-policy-arch-fi | finops-platform-idp/fi254)
cost_center_unassigned
monthly_budget_usd: 3000
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
