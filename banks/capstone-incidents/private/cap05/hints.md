**Where to look:** Inspect `/opt/ansible/ansible.cfg`, `/opt/ansible/hosts.ini`, and `/opt/ansible/site.yml`.

---

**How to inspect:** Use `cat` on all three files and run `ansible-playbook --syntax-check /opt/ansible/site.yml`.

---

**Fix strategy:** Update `host_key_checking = False`, rename `web_tier_old` → `[web_tier]`, and replace `deprecated_pkg` → `nginx`.
