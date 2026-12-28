```bash
grep -n 'legacy_group_a011' /opt/ansible/inventories/us-east/hosts.ini
sed -i 's|legacy_group_a011|[us-east_web]|g' /opt/ansible/inventories/us-east/hosts.ini
cat /opt/ansible/inventories/us-east/hosts.ini
```

**Root cause & fix:** The pre-staged file `/opt/ansible/inventories/us-east/hosts.ini` contained a drifted/misconfigured value (`legacy_group_a011`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
