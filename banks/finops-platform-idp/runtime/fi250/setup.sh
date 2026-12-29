#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/adm.yaml
---
# Production YAML configuration (finops-budget-policy-adm-fin | finops-platform-idp/fi250)
deprecated_policy_val
monthly_budget_usd: 1000
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
