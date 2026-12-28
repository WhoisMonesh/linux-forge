#!/usr/bin/env bash
mkdir -p /opt/sre/budgets
cat <<'EOF' > /opt/sre/budgets/ing.yaml
---
# Production YAML configuration (error-budget-policy-ing-slo | sre-chaos-reliability/sr177)
LEGACY_DRIFT_SR177
availability_target: 99.95
burn_rate_alert: 14.4
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
