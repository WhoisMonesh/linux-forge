```bash
grep -n 'deprecated_pkg' /opt/ansible/playbooks/backup-db.yml
sed -i 's|deprecated_pkg|pg_dump|g' /opt/ansible/playbooks/backup-db.yml
ansible-playbook --syntax-check /opt/ansible/playbooks/backup-db.yml
cat /opt/ansible/playbooks/backup-db.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/playbooks/backup-db.yml` contained a drifted/misconfigured value (`deprecated_pkg`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
