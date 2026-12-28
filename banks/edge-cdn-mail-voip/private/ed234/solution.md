```bash
grep -n 'LEGACY_DRIFT_ED234' /etc/cloudflared/conf.d/hook.yml
sed -i 's|LEGACY_DRIFT_ED234|hook.edge.example.com|g' /etc/cloudflared/conf.d/hook.yml
cat /etc/cloudflared/conf.d/hook.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/hook.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED234`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
