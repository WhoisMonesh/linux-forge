#!/usr/bin/env bash
mkdir -p /opt/sre/budgets
cat <<'EOF' > /opt/sre/budgets/mesh.yaml
---
# Production YAML configuration (error-budget-policy-mesh-slo | sre-chaos-reliability/sr185)
LEGACY_DRIFT_SR185
availability_target: 99.95
burn_rate_alert: 14.4
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
