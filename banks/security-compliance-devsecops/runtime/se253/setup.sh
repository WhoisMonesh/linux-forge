#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/app.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-app-vaul / se253)
# Environment: production | Owner: platform-sre
path "insecure_default_cfg" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se253"]
EOF
