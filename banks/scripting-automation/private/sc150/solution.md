```bash
grep -n 'LEGACY_DRIFT_SC150' /opt/scripts/logscan/fusion.sh
sed -i 's|LEGACY_DRIFT_SC150|grep -i error /var/log/syslog|g' /opt/scripts/logscan/fusion.sh
chmod +x /opt/scripts/logscan/fusion.sh
ls -l /opt/scripts/logscan/fusion.sh && head -n 25 /opt/scripts/logscan/fusion.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/logscan/fusion.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC150`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
