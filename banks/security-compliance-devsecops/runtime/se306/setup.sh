#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/log.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-log-vaul / se306)
# Environment: production | Owner: platform-sre
path "LEGACY_DRIFT_SE306" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se306"]
EOF
