**Where to look:** Start by inspecting `/opt/devsec/kyverno/batch.yaml` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Audit the policy file with `cat` / `grep -n` to spot non-compliant defaults before patching.

---

**Fix strategy:** Inspect `/opt/devsec/kyverno/batch.yaml` first to locate the drifted setting. Update the line so it enforces `name: enforce-batch` without deleting the rest of the file.
