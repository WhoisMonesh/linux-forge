```bash
grep -n 'deprecated_pkg' /opt/ansible/handlers/restart_auditd.yml
sed -i 's|deprecated_pkg|restart auditd|g' /opt/ansible/handlers/restart_auditd.yml
cat /opt/ansible/handlers/restart_auditd.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/handlers/restart_auditd.yml` contained a drifted/misconfigured value (`deprecated_pkg`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
