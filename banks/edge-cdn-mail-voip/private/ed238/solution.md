```bash
grep -n 'LEGACY_DRIFT_ED238' /etc/cloudflared/conf.d/img.yml
sed -i 's|LEGACY_DRIFT_ED238|img.edge.example.com|g' /etc/cloudflared/conf.d/img.yml
cat /etc/cloudflared/conf.d/img.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/img.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED238`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
