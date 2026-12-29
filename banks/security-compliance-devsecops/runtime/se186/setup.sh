#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/meta.yaml
---
# Production YAML configuration (falco-runtime-rule-meta-falc | security-compliance-devsecops/se186)
- rule: insecure_default_cfg
  desc: Unexpected shell in meta
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
