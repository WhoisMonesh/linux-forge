#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/edge.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-edge-vau / se279)
# Environment: production | Owner: platform-sre
path "insecure_default_cfg" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se279"]
EOF
