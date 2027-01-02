```bash
grep -n 'keepalive_disabled' /etc/cron.d/standup-digest
sed -i 's|keepalive_disabled|0 6 * * 1-5 root /usr/local/bin/standup-digest.sh|g' /etc/cron.d/standup-digest
cat /etc/cron.d/standup-digest
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/standup-digest` contained a drifted/misconfigured value (`keepalive_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
