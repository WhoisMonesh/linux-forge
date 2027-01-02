#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/ing.yaml
---
# Production YAML configuration (finops-budget-policy-ing-fin | finops-platform-idp/fi301)
cost_center_unassigned
monthly_budget_usd: 26500
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
