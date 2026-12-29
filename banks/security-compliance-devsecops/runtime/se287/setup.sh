#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/flow.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-flow-vau / se287)
# Environment: production | Owner: platform-sre
path "insecure_default_cfg" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se287"]
EOF
