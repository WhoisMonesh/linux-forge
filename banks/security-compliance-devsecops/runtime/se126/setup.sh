#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/adm.yaml
---
# Production YAML configuration (falco-runtime-rule-adm-falco | security-compliance-devsecops/se126)
- rule: insecure_default_cfg
  desc: Unexpected shell in adm
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
