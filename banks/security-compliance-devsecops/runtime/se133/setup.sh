#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/bak.yaml
---
# Production YAML configuration (falco-runtime-rule-bak-falco | security-compliance-devsecops/se133)
- rule: insecure_default_cfg
  desc: Unexpected shell in bak
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
