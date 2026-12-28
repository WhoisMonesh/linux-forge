```bash
grep -n 'LEGACY_DRIFT_ED220' /etc/cloudflared/conf.d/exp.yml
sed -i 's|LEGACY_DRIFT_ED220|exp.edge.example.com|g' /etc/cloudflared/conf.d/exp.yml
cat /etc/cloudflared/conf.d/exp.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/exp.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED220`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
