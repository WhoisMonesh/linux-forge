#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/alert.yaml
---
# Production YAML configuration (falco-runtime-rule-alert-fal | security-compliance-devsecops/se127)
- rule: insecure_default_cfg
  desc: Unexpected shell in alert
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
