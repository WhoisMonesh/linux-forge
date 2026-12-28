```bash
grep -n 'LEGACY_DRIFT_ED200' /etc/cloudflared/conf.d/bus.yml
sed -i 's|LEGACY_DRIFT_ED200|bus.edge.example.com|g' /etc/cloudflared/conf.d/bus.yml
cat /etc/cloudflared/conf.d/bus.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/bus.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED200`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
