**Where to look:** Start by inspecting `/etc/vault/policies/boot.hcl` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Audit the policy file with `cat` / `grep -n` to spot non-compliant defaults before patching.

---

**Fix strategy:** Inspect `/etc/vault/policies/boot.hcl` first to locate the drifted setting. Update the line so it enforces `secret/data/boot/*` without deleting the rest of the file.
