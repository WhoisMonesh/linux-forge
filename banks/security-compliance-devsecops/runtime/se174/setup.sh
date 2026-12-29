#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/iam.yaml
---
# Production YAML configuration (falco-runtime-rule-iam-falco | security-compliance-devsecops/se174)
- rule: insecure_default_cfg
  desc: Unexpected shell in iam
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
