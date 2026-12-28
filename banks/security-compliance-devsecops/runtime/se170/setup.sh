#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/gw.yaml
---
# Production YAML configuration (falco-runtime-rule-gw-falco | security-compliance-devsecops/se170)
- rule: LEGACY_DRIFT_SE170
  desc: Unexpected shell in gw
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
