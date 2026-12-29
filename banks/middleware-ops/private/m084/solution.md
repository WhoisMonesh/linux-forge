```bash
grep -n 'deprecated_mw_val' /etc/cron.d/cert-check
sed -i 's|deprecated_mw_val|0 4 * * * root /usr/local/bin/cert-check.sh|g' /etc/cron.d/cert-check
cat /etc/cron.d/cert-check
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/cert-check` contained a drifted/misconfigured value (`deprecated_mw_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
