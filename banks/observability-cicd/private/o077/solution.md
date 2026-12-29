```bash
grep -n 'deprecated_alert_val' /opt/sre/slos/db-write-durability.md
sed -i 's|deprecated_alert_val|99.999%|g' /opt/sre/slos/db-write-durability.md
cat /opt/sre/slos/db-write-durability.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/slos/db-write-durability.md` contained a drifted/misconfigured value (`deprecated_alert_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
