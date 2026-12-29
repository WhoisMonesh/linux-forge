#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/app.yaml
---
# Production YAML configuration (falco-runtime-rule-app-falco | security-compliance-devsecops/se129)
- rule: insecure_default_cfg
  desc: Unexpected shell in app
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
