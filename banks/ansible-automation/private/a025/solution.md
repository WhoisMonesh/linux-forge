```bash
grep -n 'legacy_group_a025' /opt/ansible/inventories/edge-yyz/hosts.ini
sed -i 's|legacy_group_a025|[edge-yyz_web]|g' /opt/ansible/inventories/edge-yyz/hosts.ini
cat /opt/ansible/inventories/edge-yyz/hosts.ini
```

**Root cause & fix:** The pre-staged file `/opt/ansible/inventories/edge-yyz/hosts.ini` contained a drifted/misconfigured value (`legacy_group_a025`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
