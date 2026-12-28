#!/usr/bin/env bash
mkdir -p /opt/sre/budgets
cat <<'EOF' > /opt/sre/budgets/cert.yaml
---
# Production YAML configuration (error-budget-policy-cert-slo | sre-chaos-reliability/sr143)
LEGACY_DRIFT_SR143
availability_target: 99.95
burn_rate_alert: 14.4
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
