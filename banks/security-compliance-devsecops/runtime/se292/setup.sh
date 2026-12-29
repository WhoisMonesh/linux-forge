#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/gql.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-gql-vaul / se292)
# Environment: production | Owner: platform-sre
path "insecure_default_cfg" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se292"]
EOF
