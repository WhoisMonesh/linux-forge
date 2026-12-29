#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/docs.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-docs-vau / se278)
# Environment: production | Owner: platform-sre
path "insecure_default_cfg" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se278"]
EOF
