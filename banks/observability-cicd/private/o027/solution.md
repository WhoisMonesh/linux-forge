```bash
grep -n 'deprecated_alert_val' /opt/logging/systemd-journal.yml
sed -i 's|deprecated_alert_val|name: systemd-journal|g' /opt/logging/systemd-journal.yml
cat /opt/logging/systemd-journal.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/systemd-journal.yml` contained a drifted/misconfigured value (`deprecated_alert_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
