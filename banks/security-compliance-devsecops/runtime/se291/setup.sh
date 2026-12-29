#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/git.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-git-vaul / se291)
# Environment: production | Owner: platform-sre
path "insecure_default_cfg" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se291"]
EOF
