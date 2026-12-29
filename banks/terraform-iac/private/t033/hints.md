**Where to look:** Start by inspecting `/opt/terraform/resources/azurerm_resource_group_core.tf` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Inspect the `.tf` block with `grep -nE 'resource|variable|module|output'` and run `terraform validate`.

---

**Fix strategy:** Inspect `/opt/terraform/resources/azurerm_resource_group_core.tf` first to locate the drifted setting. Update the line so it enforces `resource "azurerm_resource_group" "core"` without deleting the rest of the file.
