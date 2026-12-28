#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/ci.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-ci-vault / se269)
# Environment: production | Owner: platform-sre
path "LEGACY_DRIFT_SE269" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se269"]
EOF
