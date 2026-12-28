```bash
grep -n 'LEGACY_DRIFT_ED218' /etc/cloudflared/conf.d/etl.yml
sed -i 's|LEGACY_DRIFT_ED218|etl.edge.example.com|g' /etc/cloudflared/conf.d/etl.yml
cat /etc/cloudflared/conf.d/etl.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/etl.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED218`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
