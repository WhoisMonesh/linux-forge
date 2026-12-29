#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/key.yaml
---
# Production YAML configuration (falco-runtime-rule-key-falco | security-compliance-devsecops/se180)
- rule: insecure_default_cfg
  desc: Unexpected shell in key
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
