#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/mesh.yaml
---
# Production YAML configuration (falco-runtime-rule-mesh-falc | security-compliance-devsecops/se185)
- rule: LEGACY_DRIFT_SE185
  desc: Unexpected shell in mesh
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
