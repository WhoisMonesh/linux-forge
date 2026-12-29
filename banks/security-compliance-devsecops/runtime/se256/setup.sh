#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/auto.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-auto-vau / se256)
# Environment: production | Owner: platform-sre
path "insecure_default_cfg" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se256"]
EOF
