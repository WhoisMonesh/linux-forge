```bash
grep -n 'LEGACY_DRIFT_SC152' /opt/scripts/logscan/granite.sh
sed -i 's|LEGACY_DRIFT_SC152|grep -i error /var/log/syslog|g' /opt/scripts/logscan/granite.sh
chmod +x /opt/scripts/logscan/granite.sh
ls -l /opt/scripts/logscan/granite.sh && head -n 25 /opt/scripts/logscan/granite.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/logscan/granite.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC152`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
