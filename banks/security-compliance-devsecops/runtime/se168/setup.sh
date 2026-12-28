#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/gql.yaml
---
# Production YAML configuration (falco-runtime-rule-gql-falco | security-compliance-devsecops/se168)
- rule: LEGACY_DRIFT_SE168
  desc: Unexpected shell in gql
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
