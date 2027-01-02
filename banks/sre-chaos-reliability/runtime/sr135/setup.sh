#!/usr/bin/env bash
mkdir -p /opt/sre/budgets
cat <<'EOF' > /opt/sre/budgets/bill.yaml
---
# Production YAML configuration (error-budget-policy-bill-slo | sre-chaos-reliability/sr135)
slo_budget_unbounded
availability_target: 99.95
burn_rate_alert: 14.4
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
