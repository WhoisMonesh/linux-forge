#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/job.yaml
---
# Production YAML configuration (falco-runtime-rule-job-falco | security-compliance-devsecops/se179)
- rule: insecure_default_cfg
  desc: Unexpected shell in job
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
