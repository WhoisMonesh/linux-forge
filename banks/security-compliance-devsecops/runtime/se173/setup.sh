#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/hr.yaml
---
# Production YAML configuration (falco-runtime-rule-hr-falco | security-compliance-devsecops/se173)
- rule: insecure_default_cfg
  desc: Unexpected shell in hr
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
