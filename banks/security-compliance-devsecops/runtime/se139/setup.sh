#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/cache.yaml
---
# Production YAML configuration (falco-runtime-rule-cache-fal | security-compliance-devsecops/se139)
- rule: insecure_default_cfg
  desc: Unexpected shell in cache
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
