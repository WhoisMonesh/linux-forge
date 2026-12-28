```bash
grep -n 'LEGACY_DRIFT_A092' /opt/ansible/handlers/restart_postgresql.yml
sed -i 's|LEGACY_DRIFT_A092|restart postgresql|g' /opt/ansible/handlers/restart_postgresql.yml
cat /opt/ansible/handlers/restart_postgresql.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/handlers/restart_postgresql.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A092`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
