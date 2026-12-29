#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/ing.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-ing-vaul / se301)
# Environment: production | Owner: platform-sre
path "insecure_default_cfg" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se301"]
EOF
