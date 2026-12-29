```bash
grep -n 'deprecated_alert_val' /opt/sre/slos/etl-freshness.md
sed -i 's|deprecated_alert_val|15m|g' /opt/sre/slos/etl-freshness.md
cat /opt/sre/slos/etl-freshness.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/slos/etl-freshness.md` contained a drifted/misconfigured value (`deprecated_alert_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
