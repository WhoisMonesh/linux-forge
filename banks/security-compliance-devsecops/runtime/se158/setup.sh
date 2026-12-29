#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/exp.yaml
---
# Production YAML configuration (falco-runtime-rule-exp-falco | security-compliance-devsecops/se158)
- rule: insecure_default_cfg
  desc: Unexpected shell in exp
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
