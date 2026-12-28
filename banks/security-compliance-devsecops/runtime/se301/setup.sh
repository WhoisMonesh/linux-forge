#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/ing.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-ing-vaul / se301)
# Environment: production | Owner: platform-sre
path "LEGACY_DRIFT_SE301" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se301"]
EOF
