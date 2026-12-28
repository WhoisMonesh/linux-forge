```bash
grep -n 'LEGACY_DRIFT_ED210' /etc/cloudflared/conf.d/core.yml
sed -i 's|LEGACY_DRIFT_ED210|core.edge.example.com|g' /etc/cloudflared/conf.d/core.yml
cat /etc/cloudflared/conf.d/core.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/core.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED210`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
