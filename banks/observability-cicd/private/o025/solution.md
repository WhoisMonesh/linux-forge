```bash
grep -n 'deprecated_alert_val' /opt/logging/nginx-error.yml
sed -i 's|deprecated_alert_val|name: nginx-error|g' /opt/logging/nginx-error.yml
cat /opt/logging/nginx-error.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/nginx-error.yml` contained a drifted/misconfigured value (`deprecated_alert_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
