```bash
grep -n 'deprecated_unit_val' /etc/tmpfiles.d/cron.conf
sed -i 's|deprecated_unit_val|/run/cron|g' /etc/tmpfiles.d/cron.conf
cat /etc/tmpfiles.d/cron.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/cron.conf` contained a drifted/misconfigured value (`deprecated_unit_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
