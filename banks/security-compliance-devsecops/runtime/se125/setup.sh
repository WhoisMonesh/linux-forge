#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/acct.yaml
---
# Production YAML configuration (falco-runtime-rule-acct-falc | security-compliance-devsecops/se125)
- rule: LEGACY_DRIFT_SE125
  desc: Unexpected shell in acct
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
