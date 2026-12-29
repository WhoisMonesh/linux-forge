#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/fed.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-fed-vaul / se283)
# Environment: production | Owner: platform-sre
path "insecure_default_cfg" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se283"]
EOF
