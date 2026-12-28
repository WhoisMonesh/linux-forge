#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/calc.yaml
---
# Production YAML configuration (falco-runtime-rule-calc-falc | security-compliance-devsecops/se140)
- rule: LEGACY_DRIFT_SE140
  desc: Unexpected shell in calc
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
