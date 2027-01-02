#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/bak.yaml
---
# Production YAML configuration (finops-budget-policy-bak-fin | finops-platform-idp/fi257)
cost_center_unassigned
monthly_budget_usd: 4500
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
