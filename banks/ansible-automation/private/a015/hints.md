**Where to look:** Start by inspecting `/opt/ansible/inventories/ap-south/hosts.ini` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `cat` / `grep -n` to locate the stale entry, then verify with `ansible-playbook --syntax-check`.

---

**Fix strategy:** Inspect `/opt/ansible/inventories/ap-south/hosts.ini` first to locate the drifted setting. Update the line so it enforces `[ap-south_web]` without deleting the rest of the file.
