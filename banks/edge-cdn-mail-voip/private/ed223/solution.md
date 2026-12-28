```bash
grep -n 'LEGACY_DRIFT_ED223' /etc/cloudflared/conf.d/fin.yml
sed -i 's|LEGACY_DRIFT_ED223|fin.edge.example.com|g' /etc/cloudflared/conf.d/fin.yml
cat /etc/cloudflared/conf.d/fin.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/fin.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED223`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
