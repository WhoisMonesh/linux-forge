```bash
grep -n 'LEGACY_DRIFT_SC143' /opt/scripts/logscan/edge.sh
sed -i 's|LEGACY_DRIFT_SC143|grep -i error /var/log/syslog|g' /opt/scripts/logscan/edge.sh
chmod +x /opt/scripts/logscan/edge.sh
ls -l /opt/scripts/logscan/edge.sh && head -n 25 /opt/scripts/logscan/edge.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/logscan/edge.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC143`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
