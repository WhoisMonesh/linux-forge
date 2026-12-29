#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/api.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-api-vaul / se252)
# Environment: production | Owner: platform-sre
path "insecure_default_cfg" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se252"]
EOF
