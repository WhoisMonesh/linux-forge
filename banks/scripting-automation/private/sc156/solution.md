```bash
grep -n 'LEGACY_DRIFT_SC156' /opt/scripts/logscan/iron.sh
sed -i 's|LEGACY_DRIFT_SC156|grep -i error /var/log/syslog|g' /opt/scripts/logscan/iron.sh
chmod +x /opt/scripts/logscan/iron.sh
ls -l /opt/scripts/logscan/iron.sh && head -n 25 /opt/scripts/logscan/iron.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/logscan/iron.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC156`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
