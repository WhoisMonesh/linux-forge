#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/kiosk.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-kiosk-va / se305)
# Environment: production | Owner: platform-sre
path "insecure_default_cfg" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se305"]
EOF
