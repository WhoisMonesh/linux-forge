**Where to look:** Start by inspecting `/etc/falco/rules.d/batch.yaml` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Audit the policy file with `cat` / `grep -n` to spot non-compliant defaults before patching.

---

**Fix strategy:** Inspect `/etc/falco/rules.d/batch.yaml` first to locate the drifted setting. Update the line so it enforces `Detect batch Shell` without deleting the rest of the file.
