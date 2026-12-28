#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/mesh.yaml
---
# Production YAML configuration (finops-budget-policy-mesh-fi | finops-platform-idp/fi309)
LEGACY_DRIFT_FI309
monthly_budget_usd: 30500
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
