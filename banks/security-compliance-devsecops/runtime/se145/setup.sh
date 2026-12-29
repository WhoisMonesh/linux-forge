#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/ci.yaml
---
# Production YAML configuration (falco-runtime-rule-ci-falco | security-compliance-devsecops/se145)
- rule: insecure_default_cfg
  desc: Unexpected shell in ci
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
