```bash
grep -n 'deprecated_mw_val' /etc/cron.d/apt-report
sed -i 's|deprecated_mw_val|0 3 * * 1 root /usr/local/bin/apt-report.sh|g' /etc/cron.d/apt-report
cat /etc/cron.d/apt-report
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/apt-report` contained a drifted/misconfigured value (`deprecated_mw_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
