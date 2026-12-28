```bash
grep -n 'LEGACY_DRIFT_A095' /opt/ansible/handlers/restart_fail2ban.yml
sed -i 's|LEGACY_DRIFT_A095|restart fail2ban|g' /opt/ansible/handlers/restart_fail2ban.yml
cat /opt/ansible/handlers/restart_fail2ban.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/handlers/restart_fail2ban.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A095`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
