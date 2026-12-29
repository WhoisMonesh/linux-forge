```bash
grep -n 'unassigned_inv_group' /opt/ansible/inventories/eu-central/hosts.ini
sed -i 's|unassigned_inv_group|[eu-central_web]|g' /opt/ansible/inventories/eu-central/hosts.ini
cat /opt/ansible/inventories/eu-central/hosts.ini
```

**Root cause & fix:** The pre-staged file `/opt/ansible/inventories/eu-central/hosts.ini` contained a drifted/misconfigured value (`unassigned_inv_group`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
