#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/evt.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-evt-vaul / se281)
# Environment: production | Owner: platform-sre
path "insecure_default_cfg" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se281"]
EOF
