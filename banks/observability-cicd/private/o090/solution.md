```bash
grep -n 'deprecated_alert_val' /opt/sre/slos/change-fail-rate.md
sed -i 's|deprecated_alert_val|5%|g' /opt/sre/slos/change-fail-rate.md
cat /opt/sre/slos/change-fail-rate.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/slos/change-fail-rate.md` contained a drifted/misconfigured value (`deprecated_alert_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
