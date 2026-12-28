```bash
grep -n 'LEGACY_DRIFT_SC140' /opt/scripts/logscan/crown.sh
sed -i 's|LEGACY_DRIFT_SC140|grep -i error /var/log/syslog|g' /opt/scripts/logscan/crown.sh
chmod +x /opt/scripts/logscan/crown.sh
ls -l /opt/scripts/logscan/crown.sh && head -n 25 /opt/scripts/logscan/crown.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/logscan/crown.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC140`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
