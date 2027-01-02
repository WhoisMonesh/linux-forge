#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/evt.yaml
---
# Production YAML configuration (finops-budget-policy-evt-fin | finops-platform-idp/fi281)
cost_center_unassigned
monthly_budget_usd: 16500
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
