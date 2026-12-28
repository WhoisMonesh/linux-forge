```bash
grep -n 'LEGACY_DRIFT_ED202' /etc/cloudflared/conf.d/calc.yml
sed -i 's|LEGACY_DRIFT_ED202|calc.edge.example.com|g' /etc/cloudflared/conf.d/calc.yml
cat /etc/cloudflared/conf.d/calc.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/calc.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED202`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
