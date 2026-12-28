#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/cms.yaml
---
# Production YAML configuration (falco-runtime-rule-cms-falco | security-compliance-devsecops/se147)
- rule: LEGACY_DRIFT_SE147
  desc: Unexpected shell in cms
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
