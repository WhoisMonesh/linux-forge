#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/idx.yaml
---
# Production YAML configuration (falco-runtime-rule-idx-falco | security-compliance-devsecops/se175)
- rule: LEGACY_DRIFT_SE175
  desc: Unexpected shell in idx
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
