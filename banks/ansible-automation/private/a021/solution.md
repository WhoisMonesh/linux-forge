```bash
grep -n 'legacy_group_a021' /opt/ansible/inventories/edge-sin/hosts.ini
sed -i 's|legacy_group_a021|[edge-sin_web]|g' /opt/ansible/inventories/edge-sin/hosts.ini
cat /opt/ansible/inventories/edge-sin/hosts.ini
```

**Root cause & fix:** The pre-staged file `/opt/ansible/inventories/edge-sin/hosts.ini` contained a drifted/misconfigured value (`legacy_group_a021`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
