```bash
grep -n 'keepalive_disabled' /etc/cron.d/tmp-prune
sed -i 's|keepalive_disabled|0 0 * * 0 root /usr/local/bin/tmp-prune.sh|g' /etc/cron.d/tmp-prune
cat /etc/cron.d/tmp-prune
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/tmp-prune` contained a drifted/misconfigured value (`keepalive_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
