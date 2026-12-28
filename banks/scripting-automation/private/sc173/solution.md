```bash
grep -n 'LEGACY_DRIFT_SC173' /opt/scripts/logscan/node.sh
sed -i 's|LEGACY_DRIFT_SC173|grep -i error /var/log/syslog|g' /opt/scripts/logscan/node.sh
chmod +x /opt/scripts/logscan/node.sh
ls -l /opt/scripts/logscan/node.sh && head -n 25 /opt/scripts/logscan/node.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/logscan/node.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC173`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
