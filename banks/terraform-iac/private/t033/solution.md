```bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/azurerm_resource_group_core.tf
resource "azurerm_resource_group" "core" {
  location = "centralindia"
}
EOF
```
