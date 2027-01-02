#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/map.yaml
---
# Production YAML configuration (finops-budget-policy-map-fin | finops-platform-idp/fi308)
cost_center_unassigned
monthly_budget_usd: 30000
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
