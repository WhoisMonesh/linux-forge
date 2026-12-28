```bash
grep -n 'legacy_group_a014' /opt/ansible/inventories/eu-west/hosts.ini
sed -i 's|legacy_group_a014|[eu-west_web]|g' /opt/ansible/inventories/eu-west/hosts.ini
cat /opt/ansible/inventories/eu-west/hosts.ini
```

**Root cause & fix:** The pre-staged file `/opt/ansible/inventories/eu-west/hosts.ini` contained a drifted/misconfigured value (`legacy_group_a014`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
