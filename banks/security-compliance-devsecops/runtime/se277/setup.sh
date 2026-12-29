#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/dns.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-dns-vaul / se277)
# Environment: production | Owner: platform-sre
path "insecure_default_cfg" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se277"]
EOF
