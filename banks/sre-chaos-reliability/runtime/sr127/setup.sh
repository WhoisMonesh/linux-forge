#!/usr/bin/env bash
mkdir -p /opt/sre/budgets
cat <<'EOF' > /opt/sre/budgets/alert.yaml
---
# Production YAML configuration (error-budget-policy-alert-sl | sre-chaos-reliability/sr127)
LEGACY_DRIFT_SR127
availability_target: 99.95
burn_rate_alert: 14.4
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
