#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/etl.yaml
---
# Production YAML configuration (finops-budget-policy-etl-fin | finops-platform-idp/fi280)
LEGACY_DRIFT_FI280
monthly_budget_usd: 16000
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
