#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/crm.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-crm-vaul / se273)
# Environment: production | Owner: platform-sre
path "LEGACY_DRIFT_SE273" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se273"]
EOF
