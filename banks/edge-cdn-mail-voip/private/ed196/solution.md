```bash
grep -n 'LEGACY_DRIFT_ED196' /etc/cloudflared/conf.d/batch.yml
sed -i 's|LEGACY_DRIFT_ED196|batch.edge.example.com|g' /etc/cloudflared/conf.d/batch.yml
cat /etc/cloudflared/conf.d/batch.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/batch.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED196`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
