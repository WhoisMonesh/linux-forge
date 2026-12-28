```bash
grep -n 'LEGACY_DRIFT_SC174' /opt/scripts/logscan/nova.sh
sed -i 's|LEGACY_DRIFT_SC174|grep -i error /var/log/syslog|g' /opt/scripts/logscan/nova.sh
chmod +x /opt/scripts/logscan/nova.sh
ls -l /opt/scripts/logscan/nova.sh && head -n 25 /opt/scripts/logscan/nova.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/logscan/nova.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC174`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
