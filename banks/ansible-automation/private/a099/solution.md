```bash
grep -n 'LEGACY_DRIFT_A099' /opt/ansible/handlers/restart_auditd.yml
sed -i 's|LEGACY_DRIFT_A099|restart auditd|g' /opt/ansible/handlers/restart_auditd.yml
cat /opt/ansible/handlers/restart_auditd.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/handlers/restart_auditd.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A099`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
