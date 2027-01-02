#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/git.yaml
---
# Production YAML configuration (finops-budget-policy-git-fin | finops-platform-idp/fi291)
cost_center_unassigned
monthly_budget_usd: 21500
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
