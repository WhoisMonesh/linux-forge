```bash
grep -n 'LEGACY_DRIFT_ED191' /etc/cloudflared/conf.d/app.yml
sed -i 's|LEGACY_DRIFT_ED191|app.edge.example.com|g' /etc/cloudflared/conf.d/app.yml
cat /etc/cloudflared/conf.d/app.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/app.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED191`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
