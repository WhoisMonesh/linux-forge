```bash
grep -n 'LEGACY_DRIFT_ED248' /etc/cloudflared/conf.d/meta.yml
sed -i 's|LEGACY_DRIFT_ED248|meta.edge.example.com|g' /etc/cloudflared/conf.d/meta.yml
cat /etc/cloudflared/conf.d/meta.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/meta.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED248`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
