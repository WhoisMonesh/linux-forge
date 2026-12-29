#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/exp.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-exp-vaul / se282)
# Environment: production | Owner: platform-sre
path "insecure_default_cfg" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se282"]
EOF
