```bash
grep -n 'LEGACY_DRIFT_ED198' /etc/cloudflared/conf.d/blob.yml
sed -i 's|LEGACY_DRIFT_ED198|blob.edge.example.com|g' /etc/cloudflared/conf.d/blob.yml
cat /etc/cloudflared/conf.d/blob.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/blob.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED198`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
