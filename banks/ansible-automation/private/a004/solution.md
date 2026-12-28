```bash
grep -n 'legacy_group_a004' /opt/ansible/inventories/uat/hosts.ini
sed -i 's|legacy_group_a004|[uat_web]|g' /opt/ansible/inventories/uat/hosts.ini
cat /opt/ansible/inventories/uat/hosts.ini
```

**Root cause & fix:** The pre-staged file `/opt/ansible/inventories/uat/hosts.ini` contained a drifted/misconfigured value (`legacy_group_a004`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
