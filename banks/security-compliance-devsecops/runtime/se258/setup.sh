#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/batch.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-batch-va / se258)
# Environment: production | Owner: platform-sre
path "LEGACY_DRIFT_SE258" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se258"]
EOF
