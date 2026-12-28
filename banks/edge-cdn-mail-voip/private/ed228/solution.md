```bash
grep -n 'LEGACY_DRIFT_ED228' /etc/cloudflared/conf.d/geo.yml
sed -i 's|LEGACY_DRIFT_ED228|geo.edge.example.com|g' /etc/cloudflared/conf.d/geo.yml
cat /etc/cloudflared/conf.d/geo.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/geo.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED228`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
