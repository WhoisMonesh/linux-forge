```bash
grep -n 'deprecated_mw_val' /etc/cron.d/standup-digest
sed -i 's|deprecated_mw_val|0 6 * * 1-5 root /usr/local/bin/standup-digest.sh|g' /etc/cron.d/standup-digest
cat /etc/cron.d/standup-digest
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/standup-digest` contained a drifted/misconfigured value (`deprecated_mw_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
