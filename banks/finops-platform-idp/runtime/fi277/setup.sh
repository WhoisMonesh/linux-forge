#!/usr/bin/env bash
mkdir -p /opt/idp/finops
cat <<'EOF' > /opt/idp/finops/dns.yaml
---
# Production YAML configuration (finops-budget-policy-dns-fin | finops-platform-idp/fi277)
cost_center_unassigned
monthly_budget_usd: 14500
alert_threshold_pct: 80
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
