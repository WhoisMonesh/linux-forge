```bash
grep -n 'legacy_group_a003' /opt/ansible/inventories/stage/hosts.ini
sed -i 's|legacy_group_a003|[stage_web]|g' /opt/ansible/inventories/stage/hosts.ini
cat /opt/ansible/inventories/stage/hosts.ini
```

**Root cause & fix:** The pre-staged file `/opt/ansible/inventories/stage/hosts.ini` contained a drifted/misconfigured value (`legacy_group_a003`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
