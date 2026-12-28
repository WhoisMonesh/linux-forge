```bash
grep -n 'LEGACY_DRIFT_SC149' /opt/scripts/logscan/frost.sh
sed -i 's|LEGACY_DRIFT_SC149|grep -i error /var/log/syslog|g' /opt/scripts/logscan/frost.sh
chmod +x /opt/scripts/logscan/frost.sh
ls -l /opt/scripts/logscan/frost.sh && head -n 25 /opt/scripts/logscan/frost.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/logscan/frost.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC149`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
