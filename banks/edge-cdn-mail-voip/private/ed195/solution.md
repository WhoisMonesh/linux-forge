```bash
grep -n 'LEGACY_DRIFT_ED195' /etc/cloudflared/conf.d/bak.yml
sed -i 's|LEGACY_DRIFT_ED195|bak.edge.example.com|g' /etc/cloudflared/conf.d/bak.yml
cat /etc/cloudflared/conf.d/bak.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/bak.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED195`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
