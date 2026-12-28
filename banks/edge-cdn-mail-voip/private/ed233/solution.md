```bash
grep -n 'LEGACY_DRIFT_ED233' /etc/cloudflared/conf.d/ha.yml
sed -i 's|LEGACY_DRIFT_ED233|ha.edge.example.com|g' /etc/cloudflared/conf.d/ha.yml
cat /etc/cloudflared/conf.d/ha.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/ha.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED233`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
