#!/usr/bin/env bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_s3_bucket_assets.tf
# Seeded-Node: {{.node}} | Env: {{.env}} | Owner: {{.owner}} | Ticket: INC-{{.ticket}} | IP: 10.42.{{.octet}}.10
# Terraform production configuration (terraform-resource-aws-s3-bu / t009)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t009"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t009"
    env        = var.environment
  }
}

resource "aws_s3_bucket" "deprecated_old" {
  bucket = "prod-assets-lf"
}
EOF
