```bash
grep -n 'old_relay_target' /etc/cloudflared/conf.d/cron.yml
sed -i 's|old_relay_target|cron.edge.example.com|g' /etc/cloudflared/conf.d/cron.yml
cat /etc/cloudflared/conf.d/cron.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/cron.yml` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
