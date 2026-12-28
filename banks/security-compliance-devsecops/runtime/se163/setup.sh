#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/flow.yaml
---
# Production YAML configuration (falco-runtime-rule-flow-falc | security-compliance-devsecops/se163)
- rule: LEGACY_DRIFT_SE163
  desc: Unexpected shell in flow
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
