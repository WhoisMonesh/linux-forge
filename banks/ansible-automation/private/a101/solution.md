```bash
grep -n 'LEGACY_DRIFT_A101' /opt/ansible/handlers/restart_rsyslog.yml
sed -i 's|LEGACY_DRIFT_A101|restart rsyslog|g' /opt/ansible/handlers/restart_rsyslog.yml
cat /opt/ansible/handlers/restart_rsyslog.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/handlers/restart_rsyslog.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A101`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
