#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/img.yaml
---
# Production YAML configuration (falco-runtime-rule-img-falco | security-compliance-devsecops/se176)
- rule: insecure_default_cfg
  desc: Unexpected shell in img
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
