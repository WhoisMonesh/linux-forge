#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/etl.yaml
---
# Production YAML configuration (falco-runtime-rule-etl-falco | security-compliance-devsecops/se156)
- rule: insecure_default_cfg
  desc: Unexpected shell in etl
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
