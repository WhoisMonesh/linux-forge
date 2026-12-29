**Where to look:** Start by inspecting `/etc/apparmor.d/local/adm` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Audit the policy file with `cat` / `grep -n` to spot non-compliant defaults before patching.

---

**Fix strategy:** Inspect `/etc/apparmor.d/local/adm` first to locate the drifted setting. Update the line so it enforces `/usr/local/bin/adm` without deleting the rest of the file.
