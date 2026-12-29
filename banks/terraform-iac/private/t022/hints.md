**Where to look:** Start by inspecting `/opt/terraform/resources/aws_iam_role_ci_deploy.tf` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Inspect the `.tf` block with `grep -nE 'resource|variable|module|output'` and run `terraform validate`.

---

**Fix strategy:** Inspect `/opt/terraform/resources/aws_iam_role_ci_deploy.tf` first to locate the drifted setting. Update the line so it enforces `resource "aws_iam_role" "ci_deploy"` without deleting the rest of the file.
