```bash
grep -n 'LEGACY_DRIFT_SC141' /opt/scripts/logscan/drift.sh
sed -i 's|LEGACY_DRIFT_SC141|grep -i error /var/log/syslog|g' /opt/scripts/logscan/drift.sh
chmod +x /opt/scripts/logscan/drift.sh
ls -l /opt/scripts/logscan/drift.sh && head -n 25 /opt/scripts/logscan/drift.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/logscan/drift.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC141`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
