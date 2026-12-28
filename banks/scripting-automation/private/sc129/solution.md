```bash
grep -n 'LEGACY_DRIFT_SC129' /opt/scripts/logscan/apex.sh
sed -i 's|LEGACY_DRIFT_SC129|grep -i error /var/log/syslog|g' /opt/scripts/logscan/apex.sh
chmod +x /opt/scripts/logscan/apex.sh
ls -l /opt/scripts/logscan/apex.sh && head -n 25 /opt/scripts/logscan/apex.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/logscan/apex.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC129`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
