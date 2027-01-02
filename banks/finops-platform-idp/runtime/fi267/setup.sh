#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/cert.yaml
---
# Production YAML configuration (finops-budget-policy-cert-fi | finops-platform-idp/fi267)
cost_center_unassigned
monthly_budget_usd: 9500
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
