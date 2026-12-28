#!/usr/bin/env bash
mkdir -p /opt/sre/budgets
cat <<'EOF' > /opt/sre/budgets/db.yaml
---
# Production YAML configuration (error-budget-policy-db-slo | sre-chaos-reliability/sr152)
LEGACY_DRIFT_SR152
availability_target: 99.95
burn_rate_alert: 14.4
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
