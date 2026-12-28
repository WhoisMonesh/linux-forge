```bash
grep -n 'LEGACY_DRIFT_ED217' /etc/cloudflared/conf.d/edge.yml
sed -i 's|LEGACY_DRIFT_ED217|edge.edge.example.com|g' /etc/cloudflared/conf.d/edge.yml
cat /etc/cloudflared/conf.d/edge.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/edge.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED217`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
