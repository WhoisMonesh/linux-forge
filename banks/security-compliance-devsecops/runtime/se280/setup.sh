#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/etl.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-etl-vaul / se280)
# Environment: production | Owner: platform-sre
path "insecure_default_cfg" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se280"]
EOF
