#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/cron.yaml
---
# Production YAML configuration (falco-runtime-rule-cron-falc | security-compliance-devsecops/se150)
- rule: LEGACY_DRIFT_SE150
  desc: Unexpected shell in cron
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
