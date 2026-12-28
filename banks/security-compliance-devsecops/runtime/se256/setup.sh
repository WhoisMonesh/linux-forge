#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/auto.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-auto-vau / se256)
# Environment: production | Owner: platform-sre
path "LEGACY_DRIFT_SE256" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se256"]
EOF
