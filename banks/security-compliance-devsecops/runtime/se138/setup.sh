#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/bus.yaml
---
# Production YAML configuration (falco-runtime-rule-bus-falco | security-compliance-devsecops/se138)
- rule: insecure_default_cfg
  desc: Unexpected shell in bus
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
