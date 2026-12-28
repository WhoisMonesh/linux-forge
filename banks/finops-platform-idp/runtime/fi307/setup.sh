#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/mail.yaml
---
# Production YAML configuration (finops-budget-policy-mail-fi | finops-platform-idp/fi307)
LEGACY_DRIFT_FI307
monthly_budget_usd: 29500
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
