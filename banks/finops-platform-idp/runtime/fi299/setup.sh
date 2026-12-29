#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/idx.yaml
---
# Production YAML configuration (finops-budget-policy-idx-fin | finops-platform-idp/fi299)
deprecated_policy_val
monthly_budget_usd: 25500
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
