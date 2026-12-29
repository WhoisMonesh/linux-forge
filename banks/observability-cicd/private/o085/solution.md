```bash
grep -n 'deprecated_alert_val' /opt/sre/slos/cdn-cache-hit.md
sed -i 's|deprecated_alert_val|95%|g' /opt/sre/slos/cdn-cache-hit.md
cat /opt/sre/slos/cdn-cache-hit.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/slos/cdn-cache-hit.md` contained a drifted/misconfigured value (`deprecated_alert_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
