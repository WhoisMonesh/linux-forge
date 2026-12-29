```bash
grep -n 'deprecated_alert_val' /opt/logging/nginx-access.yml
sed -i 's|deprecated_alert_val|name: nginx-access|g' /opt/logging/nginx-access.yml
cat /opt/logging/nginx-access.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/nginx-access.yml` contained a drifted/misconfigured value (`deprecated_alert_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
