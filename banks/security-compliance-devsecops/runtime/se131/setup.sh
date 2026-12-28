#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/auth.yaml
---
# Production YAML configuration (falco-runtime-rule-auth-falc | security-compliance-devsecops/se131)
- rule: LEGACY_DRIFT_SE131
  desc: Unexpected shell in auth
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
