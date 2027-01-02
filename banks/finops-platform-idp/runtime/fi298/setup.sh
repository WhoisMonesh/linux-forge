#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/iam.yaml
---
# Production YAML configuration (finops-budget-policy-iam-fin | finops-platform-idp/fi298)
cost_center_unassigned
monthly_budget_usd: 25000
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
