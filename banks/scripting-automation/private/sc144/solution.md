```bash
grep -n 'strict_mode_disabled' /opt/scripts/logscan/ember.sh
sed -i 's|strict_mode_disabled|grep -i error /var/log/syslog|g' /opt/scripts/logscan/ember.sh
chmod +x /opt/scripts/logscan/ember.sh
ls -l /opt/scripts/logscan/ember.sh && head -n 25 /opt/scripts/logscan/ember.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/logscan/ember.sh` contained a drifted/misconfigured value (`strict_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
