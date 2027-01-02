#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/cli.yaml
---
# Production YAML configuration (finops-budget-policy-cli-fin | finops-platform-idp/fi270)
cost_center_unassigned
monthly_budget_usd: 11000
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
