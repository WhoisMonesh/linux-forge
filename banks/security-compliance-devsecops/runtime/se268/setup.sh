#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/chat.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-chat-vau / se268)
# Environment: production | Owner: platform-sre
path "insecure_default_cfg" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se268"]
EOF
