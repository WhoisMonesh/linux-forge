#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/log.yaml
---
# Production YAML configuration (falco-runtime-rule-log-falco | security-compliance-devsecops/se182)
- rule: LEGACY_DRIFT_SE182
  desc: Unexpected shell in log
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
