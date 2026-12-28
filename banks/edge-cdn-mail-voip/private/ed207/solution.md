```bash
grep -n 'LEGACY_DRIFT_ED207' /etc/cloudflared/conf.d/ci.yml
sed -i 's|LEGACY_DRIFT_ED207|ci.edge.example.com|g' /etc/cloudflared/conf.d/ci.yml
cat /etc/cloudflared/conf.d/ci.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/ci.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED207`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
