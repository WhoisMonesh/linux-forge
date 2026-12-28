#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/db.yaml
---
# Production YAML configuration (falco-runtime-rule-db-falco | security-compliance-devsecops/se152)
- rule: LEGACY_DRIFT_SE152
  desc: Unexpected shell in db
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
