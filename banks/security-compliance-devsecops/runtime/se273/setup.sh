#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/crm.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-crm-vaul / se273)
# Environment: production | Owner: platform-sre
path "insecure_default_cfg" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se273"]
EOF
