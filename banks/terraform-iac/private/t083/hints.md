**Where to look:** Start by inspecting `/opt/terraform/modules/kafka_msk/main.tf` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Inspect the `.tf` block with `grep -nE 'resource|variable|module|output'` and run `terraform validate`.

---

**Fix strategy:** Inspect `/opt/terraform/modules/kafka_msk/main.tf` first to locate the drifted setting. Update the line so it enforces `module "kafka_msk"` without deleting the rest of the file.
