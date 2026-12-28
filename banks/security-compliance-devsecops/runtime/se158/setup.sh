#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/exp.yaml
---
# Production YAML configuration (falco-runtime-rule-exp-falco | security-compliance-devsecops/se158)
- rule: LEGACY_DRIFT_SE158
  desc: Unexpected shell in exp
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
