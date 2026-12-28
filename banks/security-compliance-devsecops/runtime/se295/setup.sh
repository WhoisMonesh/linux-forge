#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/ha.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-ha-vault / se295)
# Environment: production | Owner: platform-sre
path "LEGACY_DRIFT_SE295" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se295"]
EOF
