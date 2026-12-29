#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/flow.yaml
---
# Production YAML configuration (falco-runtime-rule-flow-falc | security-compliance-devsecops/se163)
- rule: insecure_default_cfg
  desc: Unexpected shell in flow
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
