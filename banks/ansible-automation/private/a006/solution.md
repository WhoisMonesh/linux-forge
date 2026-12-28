```bash
grep -n 'legacy_group_a006' /opt/ansible/inventories/prod/hosts.ini
sed -i 's|legacy_group_a006|[prod_web]|g' /opt/ansible/inventories/prod/hosts.ini
cat /opt/ansible/inventories/prod/hosts.ini
```

**Root cause & fix:** The pre-staged file `/opt/ansible/inventories/prod/hosts.ini` contained a drifted/misconfigured value (`legacy_group_a006`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
