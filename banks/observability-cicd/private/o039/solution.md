```bash
grep -n 'deprecated_alert_val' /opt/logging/api-gateway.yml
sed -i 's|deprecated_alert_val|name: api-gateway|g' /opt/logging/api-gateway.yml
cat /opt/logging/api-gateway.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/api-gateway.yml` contained a drifted/misconfigured value (`deprecated_alert_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
