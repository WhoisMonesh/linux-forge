```bash
grep -n 'deprecated_alert_val' /opt/sre/slos/email-dispatch.md
sed -i 's|deprecated_alert_val|99.5%|g' /opt/sre/slos/email-dispatch.md
cat /opt/sre/slos/email-dispatch.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/slos/email-dispatch.md` contained a drifted/misconfigured value (`deprecated_alert_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
