```bash
grep -n 'legacy_group_a026' /opt/ansible/inventories/edge-ord/hosts.ini
sed -i 's|legacy_group_a026|[edge-ord_web]|g' /opt/ansible/inventories/edge-ord/hosts.ini
cat /opt/ansible/inventories/edge-ord/hosts.ini
```

**Root cause & fix:** The pre-staged file `/opt/ansible/inventories/edge-ord/hosts.ini` contained a drifted/misconfigured value (`legacy_group_a026`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
