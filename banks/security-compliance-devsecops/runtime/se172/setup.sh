#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/hook.yaml
---
# Production YAML configuration (falco-runtime-rule-hook-falc | security-compliance-devsecops/se172)
- rule: LEGACY_DRIFT_SE172
  desc: Unexpected shell in hook
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
