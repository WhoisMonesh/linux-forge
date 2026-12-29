#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/cart.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-cart-vau / se265)
# Environment: production | Owner: platform-sre
path "insecure_default_cfg" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se265"]
EOF
