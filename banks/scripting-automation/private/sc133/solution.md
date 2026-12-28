```bash
grep -n 'LEGACY_DRIFT_SC133' /opt/scripts/logscan/carbon.sh
sed -i 's|LEGACY_DRIFT_SC133|grep -i error /var/log/syslog|g' /opt/scripts/logscan/carbon.sh
chmod +x /opt/scripts/logscan/carbon.sh
ls -l /opt/scripts/logscan/carbon.sh && head -n 25 /opt/scripts/logscan/carbon.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/logscan/carbon.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC133`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
