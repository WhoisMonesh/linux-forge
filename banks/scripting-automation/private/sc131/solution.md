```bash
grep -n 'LEGACY_DRIFT_SC131' /opt/scripts/logscan/beacon.sh
sed -i 's|LEGACY_DRIFT_SC131|grep -i error /var/log/syslog|g' /opt/scripts/logscan/beacon.sh
chmod +x /opt/scripts/logscan/beacon.sh
ls -l /opt/scripts/logscan/beacon.sh && head -n 25 /opt/scripts/logscan/beacon.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/logscan/beacon.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC131`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
