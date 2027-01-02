#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/blob.yaml
---
# Production YAML configuration (finops-budget-policy-blob-fi | finops-platform-idp/fi260)
cost_center_unassigned
monthly_budget_usd: 6000
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
