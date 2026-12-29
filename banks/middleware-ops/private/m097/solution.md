```bash
grep -n 'deprecated_mw_val' /etc/cron.d/audit-export
sed -i 's|deprecated_mw_val|30 2 * * * root /usr/local/bin/audit-export.sh|g' /etc/cron.d/audit-export
cat /etc/cron.d/audit-export
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/audit-export` contained a drifted/misconfigured value (`deprecated_mw_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
