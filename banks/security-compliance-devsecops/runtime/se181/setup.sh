#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/kiosk.yaml
---
# Production YAML configuration (falco-runtime-rule-kiosk-fal | security-compliance-devsecops/se181)
- rule: insecure_default_cfg
  desc: Unexpected shell in kiosk
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
