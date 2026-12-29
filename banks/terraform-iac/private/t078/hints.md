**Where to look:** Start by inspecting `/opt/terraform/modules/sns_topic/main.tf` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Inspect the `.tf` block with `grep -nE 'resource|variable|module|output'` and run `terraform validate`.

---

**Fix strategy:** Inspect `/opt/terraform/modules/sns_topic/main.tf` first to locate the drifted setting. Update the line so it enforces `module "sns_topic"` without deleting the rest of the file.
