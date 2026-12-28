#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/fed.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-fed-vaul / se283)
# Environment: production | Owner: platform-sre
path "LEGACY_DRIFT_SE283" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se283"]
EOF
