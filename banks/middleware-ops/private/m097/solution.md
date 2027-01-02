```bash
grep -n 'keepalive_disabled' /etc/cron.d/audit-export
sed -i 's|keepalive_disabled|30 2 * * * root /usr/local/bin/audit-export.sh|g' /etc/cron.d/audit-export
cat /etc/cron.d/audit-export
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/audit-export` contained a drifted/misconfigured value (`keepalive_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
