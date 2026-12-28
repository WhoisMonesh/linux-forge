#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/docs.yaml
---
# Production YAML configuration (falco-runtime-rule-docs-falc | security-compliance-devsecops/se154)
- rule: LEGACY_DRIFT_SE154
  desc: Unexpected shell in docs
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
