```bash
grep -n 'deprecated_alert_val' /opt/logging/checkout-trace.yml
sed -i 's|deprecated_alert_val|name: checkout-trace|g' /opt/logging/checkout-trace.yml
cat /opt/logging/checkout-trace.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/checkout-trace.yml` contained a drifted/misconfigured value (`deprecated_alert_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
