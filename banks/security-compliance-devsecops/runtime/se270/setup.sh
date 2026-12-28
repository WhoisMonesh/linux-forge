#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/cli.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-cli-vaul / se270)
# Environment: production | Owner: platform-sre
path "LEGACY_DRIFT_SE270" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se270"]
EOF
