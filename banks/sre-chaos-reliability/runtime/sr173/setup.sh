#!/usr/bin/env bash
mkdir -p /opt/sre/budgets
cat <<'EOF' > /opt/sre/budgets/hr.yaml
---
# Production YAML configuration (error-budget-policy-hr-slo | sre-chaos-reliability/sr173)
deprecated_slo_val
availability_target: 99.95
burn_rate_alert: 14.4
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
