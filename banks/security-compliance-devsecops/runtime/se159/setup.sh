#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/fed.yaml
---
# Production YAML configuration (falco-runtime-rule-fed-falco | security-compliance-devsecops/se159)
- rule: insecure_default_cfg
  desc: Unexpected shell in fed
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
