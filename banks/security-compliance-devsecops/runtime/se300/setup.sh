#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/img.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-img-vaul / se300)
# Environment: production | Owner: platform-sre
path "insecure_default_cfg" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se300"]
EOF
