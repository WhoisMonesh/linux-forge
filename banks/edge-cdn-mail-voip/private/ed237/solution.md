```bash
grep -n 'LEGACY_DRIFT_ED237' /etc/cloudflared/conf.d/idx.yml
sed -i 's|LEGACY_DRIFT_ED237|idx.edge.example.com|g' /etc/cloudflared/conf.d/idx.yml
cat /etc/cloudflared/conf.d/idx.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/idx.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED237`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
