#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/ha.yaml
---
# Production YAML configuration (finops-budget-policy-ha-fino | finops-platform-idp/fi295)
LEGACY_DRIFT_FI295
monthly_budget_usd: 23500
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
