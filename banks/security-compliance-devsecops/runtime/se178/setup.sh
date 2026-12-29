#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/inv.yaml
---
# Production YAML configuration (falco-runtime-rule-inv-falco | security-compliance-devsecops/se178)
- rule: insecure_default_cfg
  desc: Unexpected shell in inv
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
