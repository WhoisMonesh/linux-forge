#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/git.yaml
---
# Production YAML configuration (falco-runtime-rule-git-falco | security-compliance-devsecops/se167)
- rule: LEGACY_DRIFT_SE167
  desc: Unexpected shell in git
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
