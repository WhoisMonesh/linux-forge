#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/boot.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-boot-vau / se261)
# Environment: production | Owner: platform-sre
path "insecure_default_cfg" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se261"]
EOF
