#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/grpc.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-grpc-vau / se293)
# Environment: production | Owner: platform-sre
path "insecure_default_cfg" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se293"]
EOF
