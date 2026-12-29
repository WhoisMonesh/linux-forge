#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/acct.yaml
---
# Production YAML configuration (falco-runtime-rule-acct-falc | security-compliance-devsecops/se125)
- rule: insecure_default_cfg
  desc: Unexpected shell in acct
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
