#!/usr/bin/env bash
mkdir -p /opt/sre/budgets
cat <<'EOF' > /opt/sre/budgets/cache.yaml
---
# Production YAML configuration (error-budget-policy-cache-sl | sre-chaos-reliability/sr139)
LEGACY_DRIFT_SR139
availability_target: 99.95
burn_rate_alert: 14.4
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
