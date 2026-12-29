```bash
grep -n 'deprecated_alert_val' /opt/logging/falco-alerts.yml
sed -i 's|deprecated_alert_val|name: falco-alerts|g' /opt/logging/falco-alerts.yml
cat /opt/logging/falco-alerts.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/falco-alerts.yml` contained a drifted/misconfigured value (`deprecated_alert_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
