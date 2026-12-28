```bash
grep -n 'LEGACY_DRIFT_ED216' /etc/cloudflared/conf.d/docs.yml
sed -i 's|LEGACY_DRIFT_ED216|docs.edge.example.com|g' /etc/cloudflared/conf.d/docs.yml
cat /etc/cloudflared/conf.d/docs.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/docs.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED216`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
