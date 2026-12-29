#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/log.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-log-vaul / se306)
# Environment: production | Owner: platform-sre
path "insecure_default_cfg" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se306"]
EOF
