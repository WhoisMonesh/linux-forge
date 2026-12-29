#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/ha.yaml
---
# Production YAML configuration (falco-runtime-rule-ha-falco | security-compliance-devsecops/se171)
- rule: insecure_default_cfg
  desc: Unexpected shell in ha
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
