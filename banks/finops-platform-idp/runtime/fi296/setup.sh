#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/hook.yaml
---
# Production YAML configuration (finops-budget-policy-hook-fi | finops-platform-idp/fi296)
cost_center_unassigned
monthly_budget_usd: 24000
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
