#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/idx.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-idx-vaul / se299)
# Environment: production | Owner: platform-sre
path "insecure_default_cfg" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se299"]
EOF
