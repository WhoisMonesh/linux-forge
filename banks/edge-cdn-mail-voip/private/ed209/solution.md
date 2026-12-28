```bash
grep -n 'LEGACY_DRIFT_ED209' /etc/cloudflared/conf.d/cms.yml
sed -i 's|LEGACY_DRIFT_ED209|cms.edge.example.com|g' /etc/cloudflared/conf.d/cms.yml
cat /etc/cloudflared/conf.d/cms.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/cms.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED209`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
