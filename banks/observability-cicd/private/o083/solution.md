```bash
grep -n 'deprecated_alert_val' /opt/sre/slos/backup-rto.md
sed -i 's|deprecated_alert_val|30m|g' /opt/sre/slos/backup-rto.md
cat /opt/sre/slos/backup-rto.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/slos/backup-rto.md` contained a drifted/misconfigured value (`deprecated_alert_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
