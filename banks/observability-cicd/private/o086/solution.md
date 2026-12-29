```bash
grep -n 'deprecated_alert_val' /opt/sre/slos/tls-renewal-lead.md
sed -i 's|deprecated_alert_val|30d|g' /opt/sre/slos/tls-renewal-lead.md
cat /opt/sre/slos/tls-renewal-lead.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/slos/tls-renewal-lead.md` contained a drifted/misconfigured value (`deprecated_alert_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
