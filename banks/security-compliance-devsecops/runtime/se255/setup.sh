#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/auth.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-auth-vau / se255)
# Environment: production | Owner: platform-sre
path "insecure_default_cfg" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se255"]
EOF
