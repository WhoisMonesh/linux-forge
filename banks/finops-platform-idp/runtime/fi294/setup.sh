#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/gw.yaml
---
# Production YAML configuration (finops-budget-policy-gw-fino | finops-platform-idp/fi294)
cost_center_unassigned
monthly_budget_usd: 23000
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
