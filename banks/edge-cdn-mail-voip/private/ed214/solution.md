```bash
grep -n 'LEGACY_DRIFT_ED214' /etc/cloudflared/conf.d/db.yml
sed -i 's|LEGACY_DRIFT_ED214|db.edge.example.com|g' /etc/cloudflared/conf.d/db.yml
cat /etc/cloudflared/conf.d/db.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/db.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED214`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
