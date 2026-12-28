#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/gw.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-gw-vault / se294)
# Environment: production | Owner: platform-sre
path "LEGACY_DRIFT_SE294" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se294"]
EOF
