```bash
grep -n 'unassigned_inv_group' /opt/ansible/inventories/edge-tok/hosts.ini
sed -i 's|unassigned_inv_group|[edge-tok_web]|g' /opt/ansible/inventories/edge-tok/hosts.ini
cat /opt/ansible/inventories/edge-tok/hosts.ini
```

**Root cause & fix:** The pre-staged file `/opt/ansible/inventories/edge-tok/hosts.ini` contained a drifted/misconfigured value (`unassigned_inv_group`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
