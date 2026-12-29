#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/iam.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-iam-vaul / se298)
# Environment: production | Owner: platform-sre
path "insecure_default_cfg" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se298"]
EOF
