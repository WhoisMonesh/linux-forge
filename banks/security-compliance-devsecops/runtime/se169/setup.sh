#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/grpc.yaml
---
# Production YAML configuration (falco-runtime-rule-grpc-falc | security-compliance-devsecops/se169)
- rule: insecure_default_cfg
  desc: Unexpected shell in grpc
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
