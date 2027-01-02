#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/img.yaml
---
# Production YAML configuration (finops-budget-policy-img-fin | finops-platform-idp/fi300)
cost_center_unassigned
monthly_budget_usd: 26000
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
