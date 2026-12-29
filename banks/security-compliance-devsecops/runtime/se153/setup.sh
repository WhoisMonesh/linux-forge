#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/dns.yaml
---
# Production YAML configuration (falco-runtime-rule-dns-falco | security-compliance-devsecops/se153)
- rule: insecure_default_cfg
  desc: Unexpected shell in dns
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
