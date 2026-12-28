#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/arch.yaml
---
# Production YAML configuration (falco-runtime-rule-arch-falc | security-compliance-devsecops/se130)
- rule: LEGACY_DRIFT_SE130
  desc: Unexpected shell in arch
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
