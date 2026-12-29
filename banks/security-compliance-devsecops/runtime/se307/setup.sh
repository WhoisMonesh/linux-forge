#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/mail.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-mail-vau / se307)
# Environment: production | Owner: platform-sre
path "insecure_default_cfg" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se307"]
EOF
