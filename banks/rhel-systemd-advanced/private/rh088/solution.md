```bash
grep -n 'deprecated_unit_val' /etc/systemd/system/watch-cron.path
sed -i 's|deprecated_unit_val|PathChanged=/opt/watch/cron|g' /etc/systemd/system/watch-cron.path
cat /etc/systemd/system/watch-cron.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-cron.path` contained a drifted/misconfigured value (`deprecated_unit_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
