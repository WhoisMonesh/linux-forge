#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/map.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-map-vaul / se308)
# Environment: production | Owner: platform-sre
path "LEGACY_DRIFT_SE308" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se308"]
EOF
