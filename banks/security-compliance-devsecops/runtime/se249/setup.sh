#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/acct.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-acct-vau / se249)
# Environment: production | Owner: platform-sre
path "insecure_default_cfg" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se249"]
EOF
