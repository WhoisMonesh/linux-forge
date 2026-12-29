#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/form.yaml
---
# Production YAML configuration (falco-runtime-rule-form-falc | security-compliance-devsecops/se164)
- rule: insecure_default_cfg
  desc: Unexpected shell in form
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
