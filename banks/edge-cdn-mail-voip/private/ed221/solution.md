```bash
grep -n 'LEGACY_DRIFT_ED221' /etc/cloudflared/conf.d/fed.yml
sed -i 's|LEGACY_DRIFT_ED221|fed.edge.example.com|g' /etc/cloudflared/conf.d/fed.yml
cat /etc/cloudflared/conf.d/fed.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/fed.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED221`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
