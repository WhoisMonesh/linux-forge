```bash
grep -n 'legacy_group_a017' /opt/ansible/inventories/edge-lon/hosts.ini
sed -i 's|legacy_group_a017|[edge-lon_web]|g' /opt/ansible/inventories/edge-lon/hosts.ini
cat /opt/ansible/inventories/edge-lon/hosts.ini
```

**Root cause & fix:** The pre-staged file `/opt/ansible/inventories/edge-lon/hosts.ini` contained a drifted/misconfigured value (`legacy_group_a017`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
