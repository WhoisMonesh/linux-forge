```bash
grep -n 'LEGACY_DRIFT_ED247' /etc/cloudflared/conf.d/mesh.yml
sed -i 's|LEGACY_DRIFT_ED247|mesh.edge.example.com|g' /etc/cloudflared/conf.d/mesh.yml
cat /etc/cloudflared/conf.d/mesh.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/mesh.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED247`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
