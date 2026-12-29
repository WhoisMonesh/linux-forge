**Where to look:** Start by inspecting `/etc/apparmor.d/local/flag` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Audit the policy file with `cat` / `grep -n` to spot non-compliant defaults before patching.

---

**Fix strategy:** Inspect `/etc/apparmor.d/local/flag` first to locate the drifted setting. Update the line so it enforces `/usr/local/bin/flag` without deleting the rest of the file.
