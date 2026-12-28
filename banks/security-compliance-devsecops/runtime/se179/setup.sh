#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/job.yaml
---
# Production YAML configuration (falco-runtime-rule-job-falco | security-compliance-devsecops/se179)
- rule: LEGACY_DRIFT_SE179
  desc: Unexpected shell in job
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
