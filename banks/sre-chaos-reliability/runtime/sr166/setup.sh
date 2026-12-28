#!/usr/bin/env bash
mkdir -p /opt/sre/budgets
cat <<'EOF' > /opt/sre/budgets/geo.yaml
---
# Production YAML configuration (error-budget-policy-geo-slo | sre-chaos-reliability/sr166)
LEGACY_DRIFT_SR166
availability_target: 99.95
burn_rate_alert: 14.4
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
