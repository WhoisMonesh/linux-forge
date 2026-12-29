#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/inv.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-inv-vaul / se302)
# Environment: production | Owner: platform-sre
path "insecure_default_cfg" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se302"]
EOF
