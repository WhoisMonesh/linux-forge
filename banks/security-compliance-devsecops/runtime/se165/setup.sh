#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/fw.yaml
---
# Production YAML configuration (falco-runtime-rule-fw-falco | security-compliance-devsecops/se165)
- rule: insecure_default_cfg
  desc: Unexpected shell in fw
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
