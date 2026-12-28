#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/arch.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-arch-vau / se254)
# Environment: production | Owner: platform-sre
path "LEGACY_DRIFT_SE254" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se254"]
EOF
