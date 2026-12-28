```bash
grep -n 'LEGACY_DRIFT_ED226' /etc/cloudflared/conf.d/form.yml
sed -i 's|LEGACY_DRIFT_ED226|form.edge.example.com|g' /etc/cloudflared/conf.d/form.yml
cat /etc/cloudflared/conf.d/form.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/form.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED226`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
