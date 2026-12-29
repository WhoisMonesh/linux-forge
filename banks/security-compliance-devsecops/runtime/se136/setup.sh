#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/blob.yaml
---
# Production YAML configuration (falco-runtime-rule-blob-falc | security-compliance-devsecops/se136)
- rule: insecure_default_cfg
  desc: Unexpected shell in blob
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
