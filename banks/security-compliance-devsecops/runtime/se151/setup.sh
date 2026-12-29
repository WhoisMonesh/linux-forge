#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/data.yaml
---
# Production YAML configuration (falco-runtime-rule-data-falc | security-compliance-devsecops/se151)
- rule: insecure_default_cfg
  desc: Unexpected shell in data
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
