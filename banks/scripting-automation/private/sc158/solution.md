```bash
grep -n 'LEGACY_DRIFT_SC158' /opt/scripts/logscan/jet.sh
sed -i 's|LEGACY_DRIFT_SC158|grep -i error /var/log/syslog|g' /opt/scripts/logscan/jet.sh
chmod +x /opt/scripts/logscan/jet.sh
ls -l /opt/scripts/logscan/jet.sh && head -n 25 /opt/scripts/logscan/jet.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/logscan/jet.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC158`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
