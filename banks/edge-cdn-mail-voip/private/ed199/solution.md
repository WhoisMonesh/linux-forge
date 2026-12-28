```bash
grep -n 'LEGACY_DRIFT_ED199' /etc/cloudflared/conf.d/boot.yml
sed -i 's|LEGACY_DRIFT_ED199|boot.edge.example.com|g' /etc/cloudflared/conf.d/boot.yml
cat /etc/cloudflared/conf.d/boot.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/boot.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED199`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
