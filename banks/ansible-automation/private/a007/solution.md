```bash
grep -n 'legacy_group_a007' /opt/ansible/inventories/dr/hosts.ini
sed -i 's|legacy_group_a007|[dr_web]|g' /opt/ansible/inventories/dr/hosts.ini
cat /opt/ansible/inventories/dr/hosts.ini
```

**Root cause & fix:** The pre-staged file `/opt/ansible/inventories/dr/hosts.ini` contained a drifted/misconfigured value (`legacy_group_a007`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
