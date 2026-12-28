#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/cart.yaml
---
# Production YAML configuration (finops-budget-policy-cart-fi | finops-platform-idp/fi265)
LEGACY_DRIFT_FI265
monthly_budget_usd: 8500
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
