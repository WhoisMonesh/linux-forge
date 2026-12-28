```bash
grep -n 'LEGACY_DRIFT_SC122' /opt/scripts/logscan/beta.sh
sed -i 's|LEGACY_DRIFT_SC122|grep -i error /var/log/syslog|g' /opt/scripts/logscan/beta.sh
chmod +x /opt/scripts/logscan/beta.sh
ls -l /opt/scripts/logscan/beta.sh && head -n 25 /opt/scripts/logscan/beta.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/logscan/beta.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC122`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
