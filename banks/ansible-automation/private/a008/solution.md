```bash
grep -n 'legacy_group_a008' /opt/ansible/inventories/sandbox/hosts.ini
sed -i 's|legacy_group_a008|[sandbox_web]|g' /opt/ansible/inventories/sandbox/hosts.ini
cat /opt/ansible/inventories/sandbox/hosts.ini
```

**Root cause & fix:** The pre-staged file `/opt/ansible/inventories/sandbox/hosts.ini` contained a drifted/misconfigured value (`legacy_group_a008`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
