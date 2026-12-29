#!/usr/bin/env bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/azurerm_resource_group_core.tf
# Terraform production configuration (terraform-resource-azurerm-r / t033)
terraform {
  required_version = ">= 1.7.0"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Target deployment environment for t033"
}

locals {
  common_tags = {
    managed_by = "terraform"
    change_id  = "t033"
    env        = var.environment
  }
}

resource "azurerm_resource_group" "deprecated_old" {
  location = "centralindia"
}
EOF
