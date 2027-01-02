#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/key.yaml
---
# Production YAML configuration (finops-budget-policy-key-fin | finops-platform-idp/fi304)
cost_center_unassigned
monthly_budget_usd: 28000
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
