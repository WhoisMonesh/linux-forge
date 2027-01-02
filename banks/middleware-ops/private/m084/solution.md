```bash
grep -n 'keepalive_disabled' /etc/cron.d/cert-check
sed -i 's|keepalive_disabled|0 4 * * * root /usr/local/bin/cert-check.sh|g' /etc/cron.d/cert-check
cat /etc/cron.d/cert-check
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/cert-check` contained a drifted/misconfigured value (`keepalive_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
