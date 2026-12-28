```bash
grep -n 'LEGACY_DRIFT_ED219' /etc/cloudflared/conf.d/evt.yml
sed -i 's|LEGACY_DRIFT_ED219|evt.edge.example.com|g' /etc/cloudflared/conf.d/evt.yml
cat /etc/cloudflared/conf.d/evt.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/evt.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED219`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
