```bash
grep -n 'LEGACY_DRIFT_A056' /opt/ansible/playbooks/backup-db.yml
sed -i 's|LEGACY_DRIFT_A056|pg_dump|g' /opt/ansible/playbooks/backup-db.yml
ansible-playbook --syntax-check /opt/ansible/playbooks/backup-db.yml
cat /opt/ansible/playbooks/backup-db.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/playbooks/backup-db.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A056`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
