#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/cron.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-cron-vau / se274)
# Environment: production | Owner: platform-sre
path "insecure_default_cfg" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se274"]
EOF
