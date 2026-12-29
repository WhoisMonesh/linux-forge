#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/hook.yaml
---
# Production YAML configuration (falco-runtime-rule-hook-falc | security-compliance-devsecops/se172)
- rule: insecure_default_cfg
  desc: Unexpected shell in hook
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
