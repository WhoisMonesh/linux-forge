#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/grpc.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-grpc-vau / se293)
# Environment: production | Owner: platform-sre
path "LEGACY_DRIFT_SE293" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se293"]
EOF
