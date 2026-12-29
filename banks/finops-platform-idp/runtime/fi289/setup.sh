#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/fw.yaml
---
# Production YAML configuration (finops-budget-policy-fw-fino | finops-platform-idp/fi289)
deprecated_policy_val
monthly_budget_usd: 20500
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
