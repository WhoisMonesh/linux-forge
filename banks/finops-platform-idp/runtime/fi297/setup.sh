#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/hr.yaml
---
# Production YAML configuration (finops-budget-policy-hr-fino | finops-platform-idp/fi297)
deprecated_policy_val
monthly_budget_usd: 24500
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
