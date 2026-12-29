#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/evt.yaml
---
# Production YAML configuration (falco-runtime-rule-evt-falco | security-compliance-devsecops/se157)
- rule: insecure_default_cfg
  desc: Unexpected shell in evt
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
