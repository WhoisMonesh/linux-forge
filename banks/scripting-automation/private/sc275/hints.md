**Where to look:** Start by inspecting `/opt/scripts/pycheck/horizon.py` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/opt/scripts/pycheck/horizon.py` first to locate the drifted setting. Update the line so it enforces `import sys; print('ok:horizon')` without deleting the rest of the file. Remember to make the script executable with `chmod +x`.
