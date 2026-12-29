```bash
grep -n 'deprecated_script_val' /opt/scripts/logscan/horizon.sh
sed -i 's|deprecated_script_val|grep -i error /var/log/syslog|g' /opt/scripts/logscan/horizon.sh
chmod +x /opt/scripts/logscan/horizon.sh
ls -l /opt/scripts/logscan/horizon.sh && head -n 25 /opt/scripts/logscan/horizon.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/logscan/horizon.sh` contained a drifted/misconfigured value (`deprecated_script_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
