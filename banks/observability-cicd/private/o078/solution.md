```bash
grep -n 'deprecated_alert_val' /opt/sre/slos/webhook-delivery.md
sed -i 's|deprecated_alert_val|99.9%|g' /opt/sre/slos/webhook-delivery.md
cat /opt/sre/slos/webhook-delivery.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/slos/webhook-delivery.md` contained a drifted/misconfigured value (`deprecated_alert_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
