**Where to look:** Start by inspecting `/opt/ansible/playbooks/install-fail2ban.yml` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `cat` / `grep -n` to locate the stale entry, then verify with `ansible-playbook --syntax-check`.

---

**Fix strategy:** Inspect `/opt/ansible/playbooks/install-fail2ban.yml` first to locate the drifted setting. Update the line so it enforces `fail2ban` without deleting the rest of the file.
