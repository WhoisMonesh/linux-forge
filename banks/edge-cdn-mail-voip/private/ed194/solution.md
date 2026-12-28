```bash
grep -n 'LEGACY_DRIFT_ED194' /etc/cloudflared/conf.d/auto.yml
sed -i 's|LEGACY_DRIFT_ED194|auto.edge.example.com|g' /etc/cloudflared/conf.d/auto.yml
cat /etc/cloudflared/conf.d/auto.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/auto.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED194`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
