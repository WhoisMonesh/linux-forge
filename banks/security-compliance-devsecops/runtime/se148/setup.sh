#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/core.yaml
---
# Production YAML configuration (falco-runtime-rule-core-falc | security-compliance-devsecops/se148)
- rule: insecure_default_cfg
  desc: Unexpected shell in core
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
