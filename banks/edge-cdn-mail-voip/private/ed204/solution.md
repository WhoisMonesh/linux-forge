```bash
grep -n 'LEGACY_DRIFT_ED204' /etc/cloudflared/conf.d/cdn.yml
sed -i 's|LEGACY_DRIFT_ED204|cdn.edge.example.com|g' /etc/cloudflared/conf.d/cdn.yml
cat /etc/cloudflared/conf.d/cdn.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/cdn.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED204`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
