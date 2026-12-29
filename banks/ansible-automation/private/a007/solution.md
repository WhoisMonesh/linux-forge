```bash
grep -n 'dr_web_old' /opt/ansible/inventories/dr/hosts.ini
sed -i 's|dr_web_old|[dr_web]|g' /opt/ansible/inventories/dr/hosts.ini
cat /opt/ansible/inventories/dr/hosts.ini
```

**Root cause & fix:** The pre-staged file `/opt/ansible/inventories/dr/hosts.ini` contained a drifted/misconfigured value (`dr_web_old`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
