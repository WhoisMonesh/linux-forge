```bash
grep -n 'LEGACY_DRIFT_ED229' /etc/cloudflared/conf.d/git.yml
sed -i 's|LEGACY_DRIFT_ED229|git.edge.example.com|g' /etc/cloudflared/conf.d/git.yml
cat /etc/cloudflared/conf.d/git.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/git.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED229`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
