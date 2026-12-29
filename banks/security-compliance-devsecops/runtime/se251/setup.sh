#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/alert.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-alert-va / se251)
# Environment: production | Owner: platform-sre
path "insecure_default_cfg" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se251"]
EOF
