```bash
grep -n 'deprecated_mw_val' /etc/cron.d/api-probe
sed -i 's|deprecated_mw_val|*/5 * * * * root /usr/local/bin/api-probe.sh|g' /etc/cron.d/api-probe
cat /etc/cron.d/api-probe
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/api-probe` contained a drifted/misconfigured value (`deprecated_mw_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
