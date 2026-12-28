#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/bak.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-bak-vaul / se257)
# Environment: production | Owner: platform-sre
path "LEGACY_DRIFT_SE257" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se257"]
EOF
