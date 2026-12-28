#!/usr/bin/env bash
mkdir -p /opt/sre/budgets
cat <<'EOF' > /opt/sre/budgets/cli.yaml
---
# Production YAML configuration (error-budget-policy-cli-slo | sre-chaos-reliability/sr146)
LEGACY_DRIFT_SR146
availability_target: 99.95
burn_rate_alert: 14.4
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
