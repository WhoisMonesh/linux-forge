**Where to look:** Start by inspecting `/opt/terraform/resources/aws_instance_bastion.tf` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Inspect the `.tf` block with `grep -nE 'resource|variable|module|output'` and run `terraform validate`.

---

**Fix strategy:** Inspect `/opt/terraform/resources/aws_instance_bastion.tf` first to locate the drifted setting. Update the line so it enforces `resource "aws_instance" "bastion"` without deleting the rest of the file.
