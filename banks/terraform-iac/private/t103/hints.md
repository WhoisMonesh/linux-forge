**Where to look:** Start by inspecting `/opt/terraform/security/sg_grpc_50051.tf` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Inspect the `.tf` block with `grep -nE 'resource|variable|module|output'` and run `terraform validate`.

---

**Fix strategy:** Inspect `/opt/terraform/security/sg_grpc_50051.tf` first to locate the drifted setting. Update the line so it enforces `from_port = 50051` without deleting the rest of the file.
