```bash
grep -n 'LEGACY_DRIFT_ED213' /etc/cloudflared/conf.d/data.yml
sed -i 's|LEGACY_DRIFT_ED213|data.edge.example.com|g' /etc/cloudflared/conf.d/data.yml
cat /etc/cloudflared/conf.d/data.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/data.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED213`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
