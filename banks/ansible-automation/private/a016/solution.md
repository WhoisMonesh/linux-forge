```bash
grep -n 'legacy_group_a016' /opt/ansible/inventories/ap-east/hosts.ini
sed -i 's|legacy_group_a016|[ap-east_web]|g' /opt/ansible/inventories/ap-east/hosts.ini
cat /opt/ansible/inventories/ap-east/hosts.ini
```

**Root cause & fix:** The pre-staged file `/opt/ansible/inventories/ap-east/hosts.ini` contained a drifted/misconfigured value (`legacy_group_a016`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
