```bash
grep -n 'deprecated_alert_val' /opt/logging/auth-events.yml
sed -i 's|deprecated_alert_val|name: auth-events|g' /opt/logging/auth-events.yml
cat /opt/logging/auth-events.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/auth-events.yml` contained a drifted/misconfigured value (`deprecated_alert_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
