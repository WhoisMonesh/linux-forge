#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/kiosk.yaml
---
# Production YAML configuration (finops-budget-policy-kiosk-f | finops-platform-idp/fi305)
cost_center_unassigned
monthly_budget_usd: 28500
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
