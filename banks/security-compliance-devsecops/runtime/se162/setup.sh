#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/flag.yaml
---
# Production YAML configuration (falco-runtime-rule-flag-falc | security-compliance-devsecops/se162)
- rule: LEGACY_DRIFT_SE162
  desc: Unexpected shell in flag
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
