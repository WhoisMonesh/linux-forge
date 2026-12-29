**Where to look:** Start by inspecting `/opt/terraform/vars/eks_version.tf` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Inspect the `.tf` block with `grep -nE 'resource|variable|module|output'` and run `terraform validate`.

---

**Fix strategy:** Inspect `/opt/terraform/vars/eks_version.tf` first to locate the drifted setting. Update the line so it enforces `variable "eks_version"` without deleting the rest of the file.
