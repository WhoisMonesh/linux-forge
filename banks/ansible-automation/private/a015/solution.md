```bash
grep -n 'legacy_group_a015' /opt/ansible/inventories/ap-south/hosts.ini
sed -i 's|legacy_group_a015|[ap-south_web]|g' /opt/ansible/inventories/ap-south/hosts.ini
cat /opt/ansible/inventories/ap-south/hosts.ini
```

**Root cause & fix:** The pre-staged file `/opt/ansible/inventories/ap-south/hosts.ini` contained a drifted/misconfigured value (`legacy_group_a015`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
