```bash
grep -n 'LEGACY_DRIFT_SC157' /opt/scripts/logscan/jade.sh
sed -i 's|LEGACY_DRIFT_SC157|grep -i error /var/log/syslog|g' /opt/scripts/logscan/jade.sh
chmod +x /opt/scripts/logscan/jade.sh
ls -l /opt/scripts/logscan/jade.sh && head -n 25 /opt/scripts/logscan/jade.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/logscan/jade.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC157`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
