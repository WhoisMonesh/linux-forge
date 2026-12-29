#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/blob.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-blob-vau / se260)
# Environment: production | Owner: platform-sre
path "insecure_default_cfg" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se260"]
EOF
