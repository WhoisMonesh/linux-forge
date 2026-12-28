#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/hook.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-hook-vau / se296)
# Environment: production | Owner: platform-sre
path "LEGACY_DRIFT_SE296" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se296"]
EOF
