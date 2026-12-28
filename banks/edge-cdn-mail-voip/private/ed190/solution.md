```bash
grep -n 'LEGACY_DRIFT_ED190' /etc/cloudflared/conf.d/api.yml
sed -i 's|LEGACY_DRIFT_ED190|api.edge.example.com|g' /etc/cloudflared/conf.d/api.yml
cat /etc/cloudflared/conf.d/api.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/api.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED190`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
