```bash
grep -n 'legacy_group_a020' /opt/ansible/inventories/edge-fra/hosts.ini
sed -i 's|legacy_group_a020|[edge-fra_web]|g' /opt/ansible/inventories/edge-fra/hosts.ini
cat /opt/ansible/inventories/edge-fra/hosts.ini
```

**Root cause & fix:** The pre-staged file `/opt/ansible/inventories/edge-fra/hosts.ini` contained a drifted/misconfigured value (`legacy_group_a020`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
