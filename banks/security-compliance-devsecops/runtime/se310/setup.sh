#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/meta.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-meta-vau / se310)
# Environment: production | Owner: platform-sre
path "insecure_default_cfg" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se310"]
EOF
