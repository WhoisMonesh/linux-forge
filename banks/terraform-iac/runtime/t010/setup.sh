#!/usr/bin/env bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_s3_bucket_backups.tf
# Seeded-Node: {{.node}} | Env: {{.env}} | Owner: {{.owner}} | Ticket: INC-{{.ticket}} | IP: 10.42.{{.octet}}.10
# Terraform production configuration (terraform-resource-aws-s3-bu / t010)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t010"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t010"
    env        = var.environment
  }
}

resource "aws_s3_bucket" "deprecated_old" {
  bucket = "prod-backups-lf"
}
EOF
