#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/ci.yaml
---
# Production YAML configuration (finops-budget-policy-ci-fino | finops-platform-idp/fi269)
cost_center_unassigned
monthly_budget_usd: 10500
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
