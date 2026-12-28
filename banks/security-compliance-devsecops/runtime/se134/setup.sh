#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/batch.yaml
---
# Production YAML configuration (falco-runtime-rule-batch-fal | security-compliance-devsecops/se134)
- rule: LEGACY_DRIFT_SE134
  desc: Unexpected shell in batch
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
