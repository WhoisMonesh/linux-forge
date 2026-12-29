#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/geo.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-geo-vaul / se290)
# Environment: production | Owner: platform-sre
path "insecure_default_cfg" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se290"]
EOF
