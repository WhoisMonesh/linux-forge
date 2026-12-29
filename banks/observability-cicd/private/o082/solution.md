```bash
grep -n 'deprecated_alert_val' /opt/sre/slos/backup-rpo.md
sed -i 's|deprecated_alert_val|5m|g' /opt/sre/slos/backup-rpo.md
cat /opt/sre/slos/backup-rpo.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/slos/backup-rpo.md` contained a drifted/misconfigured value (`deprecated_alert_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
