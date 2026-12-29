#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/cdn.yaml
---
# Production YAML configuration (falco-runtime-rule-cdn-falco | security-compliance-devsecops/se142)
- rule: insecure_default_cfg
  desc: Unexpected shell in cdn
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
