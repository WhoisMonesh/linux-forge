#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/bus.yaml
---
# Production YAML configuration (finops-budget-policy-bus-fin | finops-platform-idp/fi262)
cost_center_unassigned
monthly_budget_usd: 7000
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
