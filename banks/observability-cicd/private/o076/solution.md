```bash
grep -n 'deprecated_alert_val' /opt/sre/slos/search-latency-p99.md
sed -i 's|deprecated_alert_val|300ms|g' /opt/sre/slos/search-latency-p99.md
cat /opt/sre/slos/search-latency-p99.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/slos/search-latency-p99.md` contained a drifted/misconfigured value (`deprecated_alert_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
