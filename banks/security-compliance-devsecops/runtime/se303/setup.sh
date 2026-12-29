#!/usr/bin/env bash
mkdir -p /etc/vault/policies
cat <<'EOF' > /etc/vault/policies/job.hcl
# HashiCorp HCL policy/configuration (hashicorp-vault-hcl-job-vaul / se303)
# Environment: production | Owner: platform-sre
path "insecure_default_cfg" {
  capabilities = ["read"]
}
# Audit metadata block
labels = ["env=prod", "change=se303"]
EOF
