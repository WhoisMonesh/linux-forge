#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/boot.yaml
---
# Production YAML configuration (falco-runtime-rule-boot-falc | security-compliance-devsecops/se137)
- rule: insecure_default_cfg
  desc: Unexpected shell in boot
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
