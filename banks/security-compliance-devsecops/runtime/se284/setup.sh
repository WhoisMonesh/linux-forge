#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/file.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-file-vau / se284)
# Environment: production | Owner: platform-sre
path "LEGACY_DRIFT_SE284" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se284"]
EOF
