#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/bus.yaml
---
# Production YAML configuration (finops-budget-policy-bus-fin | finops-platform-idp/fi262)
LEGACY_DRIFT_FI262
monthly_budget_usd: 7000
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
