#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/log.yaml
---
# Production YAML configuration (falco-runtime-rule-log-falco | security-compliance-devsecops/se182)
- rule: insecure_default_cfg
  desc: Unexpected shell in log
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
