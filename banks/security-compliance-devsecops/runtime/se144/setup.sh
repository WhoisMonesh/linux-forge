#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/chat.yaml
---
# Production YAML configuration (falco-runtime-rule-chat-falc | security-compliance-devsecops/se144)
- rule: insecure_default_cfg
  desc: Unexpected shell in chat
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
