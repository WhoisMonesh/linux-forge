```bash
grep -n 'legacy_group_a005' /opt/ansible/inventories/preprod/hosts.ini
sed -i 's|legacy_group_a005|[preprod_web]|g' /opt/ansible/inventories/preprod/hosts.ini
cat /opt/ansible/inventories/preprod/hosts.ini
```

**Root cause & fix:** The pre-staged file `/opt/ansible/inventories/preprod/hosts.ini` contained a drifted/misconfigured value (`legacy_group_a005`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
