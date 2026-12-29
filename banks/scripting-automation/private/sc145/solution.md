```bash
grep -n 'deprecated_script_val' /opt/scripts/logscan/falcon.sh
sed -i 's|deprecated_script_val|grep -i error /var/log/syslog|g' /opt/scripts/logscan/falcon.sh
chmod +x /opt/scripts/logscan/falcon.sh
ls -l /opt/scripts/logscan/falcon.sh && head -n 25 /opt/scripts/logscan/falcon.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/logscan/falcon.sh` contained a drifted/misconfigured value (`deprecated_script_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
