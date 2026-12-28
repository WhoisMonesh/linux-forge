```bash
grep -n 'LEGACY_DRIFT_ED193' /etc/cloudflared/conf.d/auth.yml
sed -i 's|LEGACY_DRIFT_ED193|auth.edge.example.com|g' /etc/cloudflared/conf.d/auth.yml
cat /etc/cloudflared/conf.d/auth.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/auth.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED193`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
