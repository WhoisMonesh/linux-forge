```bash
grep -n 'deprecated_mw_val' /etc/cron.d/tmp-prune
sed -i 's|deprecated_mw_val|0 0 * * 0 root /usr/local/bin/tmp-prune.sh|g' /etc/cron.d/tmp-prune
cat /etc/cron.d/tmp-prune
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/tmp-prune` contained a drifted/misconfigured value (`deprecated_mw_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
