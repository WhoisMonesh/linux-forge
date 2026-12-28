```bash
grep -n 'LEGACY_DRIFT_ED235' /etc/cloudflared/conf.d/hr.yml
sed -i 's|LEGACY_DRIFT_ED235|hr.edge.example.com|g' /etc/cloudflared/conf.d/hr.yml
cat /etc/cloudflared/conf.d/hr.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/hr.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED235`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
