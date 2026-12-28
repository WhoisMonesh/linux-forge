```bash
grep -n 'LEGACY_DRIFT_SC171' /opt/scripts/logscan/nexus.sh
sed -i 's|LEGACY_DRIFT_SC171|grep -i error /var/log/syslog|g' /opt/scripts/logscan/nexus.sh
chmod +x /opt/scripts/logscan/nexus.sh
ls -l /opt/scripts/logscan/nexus.sh && head -n 25 /opt/scripts/logscan/nexus.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/logscan/nexus.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC171`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
