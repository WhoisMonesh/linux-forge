#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/cli.yaml
---
# Production YAML configuration (falco-runtime-rule-cli-falco | security-compliance-devsecops/se146)
- rule: insecure_default_cfg
  desc: Unexpected shell in cli
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
