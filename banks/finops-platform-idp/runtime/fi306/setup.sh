#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/log.yaml
---
# Production YAML configuration (finops-budget-policy-log-fin | finops-platform-idp/fi306)
deprecated_policy_val
monthly_budget_usd: 29000
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
