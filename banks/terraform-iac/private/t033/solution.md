```bash
grep -n 'resource "azurerm_resource_group" "deprecated_old"' /opt/terraform/resources/azurerm_resource_group_core.tf
sed -i 's|resource "azurerm_resource_group" "deprecated_old"|resource "azurerm_resource_group" "core"|g' /opt/terraform/resources/azurerm_resource_group_core.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/azurerm_resource_group_core.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/azurerm_resource_group_core.tf` contained a drifted/misconfigured value (`resource "azurerm_resource_group" "deprecated_old"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
