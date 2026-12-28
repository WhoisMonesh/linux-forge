```bash
grep -n 'LEGACY_DRIFT_ED224' /etc/cloudflared/conf.d/flag.yml
sed -i 's|LEGACY_DRIFT_ED224|flag.edge.example.com|g' /etc/cloudflared/conf.d/flag.yml
cat /etc/cloudflared/conf.d/flag.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/flag.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED224`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
