```bash
grep -n 'LEGACY_DRIFT_ED201' /etc/cloudflared/conf.d/cache.yml
sed -i 's|LEGACY_DRIFT_ED201|cache.edge.example.com|g' /etc/cloudflared/conf.d/cache.yml
cat /etc/cloudflared/conf.d/cache.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/cache.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED201`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
