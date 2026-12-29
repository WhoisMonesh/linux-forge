#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/auth.yaml
---
# Production YAML configuration (falco-runtime-rule-auth-falc | security-compliance-devsecops/se131)
- rule: insecure_default_cfg
  desc: Unexpected shell in auth
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
