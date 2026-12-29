```bash
grep -n 'deprecated_alert_val' /opt/logging/billing-trace.yml
sed -i 's|deprecated_alert_val|name: billing-trace|g' /opt/logging/billing-trace.yml
cat /opt/logging/billing-trace.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/billing-trace.yml` contained a drifted/misconfigured value (`deprecated_alert_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
