```bash
grep -n 'deprecated_alert_val' /opt/logging/postgres-slow.yml
sed -i 's|deprecated_alert_val|name: postgres-slow|g' /opt/logging/postgres-slow.yml
cat /opt/logging/postgres-slow.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/postgres-slow.yml` contained a drifted/misconfigured value (`deprecated_alert_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
