```bash
grep -n 'LEGACY_DRIFT_ED189' /etc/cloudflared/conf.d/alert.yml
sed -i 's|LEGACY_DRIFT_ED189|alert.edge.example.com|g' /etc/cloudflared/conf.d/alert.yml
cat /etc/cloudflared/conf.d/alert.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/alert.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED189`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
