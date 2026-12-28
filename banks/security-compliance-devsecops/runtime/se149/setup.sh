#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/crm.yaml
---
# Production YAML configuration (falco-runtime-rule-crm-falco | security-compliance-devsecops/se149)
- rule: LEGACY_DRIFT_SE149
  desc: Unexpected shell in crm
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
