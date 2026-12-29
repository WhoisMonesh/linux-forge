#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/mesh.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-mesh-vau / se309)
# Environment: production | Owner: platform-sre
path "insecure_default_cfg" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se309"]
EOF
