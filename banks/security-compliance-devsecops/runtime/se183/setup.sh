#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/mail.yaml
---
# Production YAML configuration (falco-runtime-rule-mail-falc | security-compliance-devsecops/se183)
- rule: LEGACY_DRIFT_SE183
  desc: Unexpected shell in mail
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
