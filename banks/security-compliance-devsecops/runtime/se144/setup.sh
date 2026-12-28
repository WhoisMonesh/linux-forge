#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/chat.yaml
---
# Production YAML configuration (falco-runtime-rule-chat-falc | security-compliance-devsecops/se144)
- rule: LEGACY_DRIFT_SE144
  desc: Unexpected shell in chat
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
