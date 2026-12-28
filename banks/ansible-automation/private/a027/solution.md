```bash
grep -n 'legacy_group_a027' /opt/ansible/inventories/edge-lax/hosts.ini
sed -i 's|legacy_group_a027|[edge-lax_web]|g' /opt/ansible/inventories/edge-lax/hosts.ini
cat /opt/ansible/inventories/edge-lax/hosts.ini
```

**Root cause & fix:** The pre-staged file `/opt/ansible/inventories/edge-lax/hosts.ini` contained a drifted/misconfigured value (`legacy_group_a027`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
