#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/edge.yaml
---
# Production YAML configuration (finops-budget-policy-edge-fi | finops-platform-idp/fi279)
cost_center_unassigned
monthly_budget_usd: 15500
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
