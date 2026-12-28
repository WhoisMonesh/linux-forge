#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/flow.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-flow-vau / se287)
# Environment: production | Owner: platform-sre
path "LEGACY_DRIFT_SE287" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se287"]
EOF
