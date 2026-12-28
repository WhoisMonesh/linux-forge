#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/cms.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-cms-vaul / se271)
# Environment: production | Owner: platform-sre
path "LEGACY_DRIFT_SE271" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se271"]
EOF
