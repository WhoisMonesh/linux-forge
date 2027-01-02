```bash
grep -n 'keepalive_disabled' /etc/cron.d/apt-report
sed -i 's|keepalive_disabled|0 3 * * 1 root /usr/local/bin/apt-report.sh|g' /etc/cron.d/apt-report
cat /etc/cron.d/apt-report
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/apt-report` contained a drifted/misconfigured value (`keepalive_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
