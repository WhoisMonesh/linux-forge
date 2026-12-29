#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/file.yaml
---
# Production YAML configuration (falco-runtime-rule-file-falc | security-compliance-devsecops/se160)
- rule: insecure_default_cfg
  desc: Unexpected shell in file
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
