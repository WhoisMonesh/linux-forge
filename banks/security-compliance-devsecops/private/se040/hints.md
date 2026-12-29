**Where to look:** Start by inspecting `/opt/devsec/opa/form.rego` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Audit the policy file with `cat` / `grep -n` to spot non-compliant defaults before patching.

---

**Fix strategy:** Inspect `/opt/devsec/opa/form.rego` first to locate the drifted setting. Update the line so it enforces `package form.authz` without deleting the rest of the file.
