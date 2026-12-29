#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/api.yaml
---
# Production YAML configuration (falco-runtime-rule-api-falco | security-compliance-devsecops/se128)
- rule: insecure_default_cfg
  desc: Unexpected shell in api
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
