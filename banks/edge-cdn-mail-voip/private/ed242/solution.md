```bash
grep -n 'LEGACY_DRIFT_ED242' /etc/cloudflared/conf.d/key.yml
sed -i 's|LEGACY_DRIFT_ED242|key.edge.example.com|g' /etc/cloudflared/conf.d/key.yml
cat /etc/cloudflared/conf.d/key.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/key.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED242`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
