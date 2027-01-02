#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/boot.yaml
---
# Production YAML configuration (finops-budget-policy-boot-fi | finops-platform-idp/fi261)
cost_center_unassigned
monthly_budget_usd: 6500
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
