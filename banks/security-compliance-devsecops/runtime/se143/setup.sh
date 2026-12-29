#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/cert.yaml
---
# Production YAML configuration (falco-runtime-rule-cert-falc | security-compliance-devsecops/se143)
- rule: insecure_default_cfg
  desc: Unexpected shell in cert
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
