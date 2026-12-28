```bash
grep -n 'LEGACY_DRIFT_SC169' /opt/scripts/logscan/mesh.sh
sed -i 's|LEGACY_DRIFT_SC169|grep -i error /var/log/syslog|g' /opt/scripts/logscan/mesh.sh
chmod +x /opt/scripts/logscan/mesh.sh
ls -l /opt/scripts/logscan/mesh.sh && head -n 25 /opt/scripts/logscan/mesh.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/logscan/mesh.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC169`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
