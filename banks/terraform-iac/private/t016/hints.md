**Where to look:** Start by inspecting `/opt/terraform/resources/aws_ecs_cluster_apps.tf` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Inspect the `.tf` block with `grep -nE 'resource|variable|module|output'` and run `terraform validate`.

---

**Fix strategy:** Inspect `/opt/terraform/resources/aws_ecs_cluster_apps.tf` first to locate the drifted setting. Update the line so it enforces `resource "aws_ecs_cluster" "apps"` without deleting the rest of the file.
