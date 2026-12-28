#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/geo.yaml
---
# Production YAML configuration (falco-runtime-rule-geo-falco | security-compliance-devsecops/se166)
- rule: LEGACY_DRIFT_SE166
  desc: Unexpected shell in geo
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
