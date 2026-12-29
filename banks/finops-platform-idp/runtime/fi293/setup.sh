#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/grpc.yaml
---
# Production YAML configuration (finops-budget-policy-grpc-fi | finops-platform-idp/fi293)
deprecated_policy_val
monthly_budget_usd: 22500
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
