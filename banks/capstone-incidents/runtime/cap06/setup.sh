#!/usr/bin/env bash
mkdir -p /opt/terraform/prod
cat <<'EOF' > /opt/terraform/prod/main.tf
# Seeded: {{.node}} | {{.env}} | INC-{{.ticket}}
terraform {
  required_version = ">= 1.7.0"
}
legacy_backend_block {
  cidr_block = "10.50.0.0/16"
}
EOF
cat <<'EOF' > /opt/terraform/prod/variables.tf
variable "legacy_region_var" {
  type    = string
  default = "us-east-1"
}
EOF
