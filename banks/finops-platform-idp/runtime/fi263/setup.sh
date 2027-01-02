#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/cache.yaml
---
# Production YAML configuration (finops-budget-policy-cache-f | finops-platform-idp/fi263)
cost_center_unassigned
monthly_budget_usd: 7500
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
