#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/geo.yaml
---
# Production YAML configuration (falco-runtime-rule-geo-falco | security-compliance-devsecops/se166)
- rule: insecure_default_cfg
  desc: Unexpected shell in geo
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
