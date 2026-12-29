**Where to look:** Start by inspecting `/opt/ansible/group_vars/tls_certbot.yml` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `cat` / `grep -n` to locate the stale entry, then verify with `ansible-playbook --syntax-check`.

---

**Fix strategy:** Inspect `/opt/ansible/group_vars/tls_certbot.yml` first to locate the drifted setting. Update the line so it enforces `role_name: tls_certbot` without deleting the rest of the file.
