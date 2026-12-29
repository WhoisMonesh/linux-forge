#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/cdn.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-cdn-vaul / se266)
# Environment: production | Owner: platform-sre
path "insecure_default_cfg" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se266"]
EOF
