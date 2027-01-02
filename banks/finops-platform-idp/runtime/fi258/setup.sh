#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/batch.yaml
---
# Production YAML configuration (finops-budget-policy-batch-f | finops-platform-idp/fi258)
cost_center_unassigned
monthly_budget_usd: 5000
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
