#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/fin.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-fin-vaul / se285)
# Environment: production | Owner: platform-sre
path "LEGACY_DRIFT_SE285" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se285"]
EOF
