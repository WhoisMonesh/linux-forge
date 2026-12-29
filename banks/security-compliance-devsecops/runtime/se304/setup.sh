#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/key.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-key-vaul / se304)
# Environment: production | Owner: platform-sre
path "insecure_default_cfg" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se304"]
EOF
