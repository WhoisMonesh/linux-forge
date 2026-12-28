```bash
grep -n 'LEGACY_DRIFT_ED205' /etc/cloudflared/conf.d/cert.yml
sed -i 's|LEGACY_DRIFT_ED205|cert.edge.example.com|g' /etc/cloudflared/conf.d/cert.yml
cat /etc/cloudflared/conf.d/cert.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/cert.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED205`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
