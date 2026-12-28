#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/hr.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-hr-vault / se297)
# Environment: production | Owner: platform-sre
path "LEGACY_DRIFT_SE297" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se297"]
EOF
