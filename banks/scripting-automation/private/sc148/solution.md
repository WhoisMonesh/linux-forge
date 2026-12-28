```bash
grep -n 'LEGACY_DRIFT_SC148' /opt/scripts/logscan/forge.sh
sed -i 's|LEGACY_DRIFT_SC148|grep -i error /var/log/syslog|g' /opt/scripts/logscan/forge.sh
chmod +x /opt/scripts/logscan/forge.sh
ls -l /opt/scripts/logscan/forge.sh && head -n 25 /opt/scripts/logscan/forge.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/logscan/forge.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC148`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
