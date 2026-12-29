#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/flag.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-flag-vau / se286)
# Environment: production | Owner: platform-sre
path "insecure_default_cfg" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se286"]
EOF
