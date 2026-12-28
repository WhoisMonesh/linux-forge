```bash
grep -n 'legacy_group_a001' /opt/ansible/inventories/dev/hosts.ini
sed -i 's|legacy_group_a001|[dev_web]|g' /opt/ansible/inventories/dev/hosts.ini
cat /opt/ansible/inventories/dev/hosts.ini
```

**Root cause & fix:** The pre-staged file `/opt/ansible/inventories/dev/hosts.ini` contained a drifted/misconfigured value (`legacy_group_a001`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
