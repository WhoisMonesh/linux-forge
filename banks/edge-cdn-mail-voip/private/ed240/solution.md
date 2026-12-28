```bash
grep -n 'LEGACY_DRIFT_ED240' /etc/cloudflared/conf.d/inv.yml
sed -i 's|LEGACY_DRIFT_ED240|inv.edge.example.com|g' /etc/cloudflared/conf.d/inv.yml
cat /etc/cloudflared/conf.d/inv.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/inv.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED240`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
