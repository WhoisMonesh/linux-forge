#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/chat.yaml
---
# Production YAML configuration (finops-budget-policy-chat-fi | finops-platform-idp/fi268)
cost_center_unassigned
monthly_budget_usd: 10000
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
