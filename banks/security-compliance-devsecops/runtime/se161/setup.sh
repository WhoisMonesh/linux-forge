#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/fin.yaml
---
# Production YAML configuration (falco-runtime-rule-fin-falco | security-compliance-devsecops/se161)
- rule: insecure_default_cfg
  desc: Unexpected shell in fin
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
