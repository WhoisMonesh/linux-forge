```bash
grep -n 'deprecated_alert_val' /opt/sre/slos/deploy-lead-time.md
sed -i 's|deprecated_alert_val|1h|g' /opt/sre/slos/deploy-lead-time.md
cat /opt/sre/slos/deploy-lead-time.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/slos/deploy-lead-time.md` contained a drifted/misconfigured value (`deprecated_alert_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
