#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/ing.yaml
---
# Production YAML configuration (falco-runtime-rule-ing-falco | security-compliance-devsecops/se177)
- rule: LEGACY_DRIFT_SE177
  desc: Unexpected shell in ing
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
