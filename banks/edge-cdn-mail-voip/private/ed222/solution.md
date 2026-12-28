```bash
grep -n 'LEGACY_DRIFT_ED222' /etc/cloudflared/conf.d/file.yml
sed -i 's|LEGACY_DRIFT_ED222|file.edge.example.com|g' /etc/cloudflared/conf.d/file.yml
cat /etc/cloudflared/conf.d/file.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/file.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED222`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
