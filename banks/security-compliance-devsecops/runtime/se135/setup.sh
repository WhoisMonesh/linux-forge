#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/bill.yaml
---
# Production YAML configuration (falco-runtime-rule-bill-falc | security-compliance-devsecops/se135)
- rule: insecure_default_cfg
  desc: Unexpected shell in bill
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
