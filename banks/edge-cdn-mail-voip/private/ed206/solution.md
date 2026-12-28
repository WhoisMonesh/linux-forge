```bash
grep -n 'LEGACY_DRIFT_ED206' /etc/cloudflared/conf.d/chat.yml
sed -i 's|LEGACY_DRIFT_ED206|chat.edge.example.com|g' /etc/cloudflared/conf.d/chat.yml
cat /etc/cloudflared/conf.d/chat.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/chat.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED206`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
