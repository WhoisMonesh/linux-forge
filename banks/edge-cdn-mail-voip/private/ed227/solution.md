```bash
grep -n 'LEGACY_DRIFT_ED227' /etc/cloudflared/conf.d/fw.yml
sed -i 's|LEGACY_DRIFT_ED227|fw.edge.example.com|g' /etc/cloudflared/conf.d/fw.yml
cat /etc/cloudflared/conf.d/fw.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/fw.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED227`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
