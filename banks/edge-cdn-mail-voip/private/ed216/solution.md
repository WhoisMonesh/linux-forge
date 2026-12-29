```bash
grep -n 'old_relay_target' /etc/cloudflared/conf.d/docs.yml
sed -i 's|old_relay_target|docs.edge.example.com|g' /etc/cloudflared/conf.d/docs.yml
cat /etc/cloudflared/conf.d/docs.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/docs.yml` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
