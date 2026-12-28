```bash
grep -n 'legacy_group_a012' /opt/ansible/inventories/us-west/hosts.ini
sed -i 's|legacy_group_a012|[us-west_web]|g' /opt/ansible/inventories/us-west/hosts.ini
cat /opt/ansible/inventories/us-west/hosts.ini
```

**Root cause & fix:** The pre-staged file `/opt/ansible/inventories/us-west/hosts.ini` contained a drifted/misconfigured value (`legacy_group_a012`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
