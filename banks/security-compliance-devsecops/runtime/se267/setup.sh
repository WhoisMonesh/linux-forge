#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/cert.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-cert-vau / se267)
# Environment: production | Owner: platform-sre
path "insecure_default_cfg" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se267"]
EOF
