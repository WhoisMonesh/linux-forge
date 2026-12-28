```bash
grep -n 'LEGACY_DRIFT_ED187' /etc/cloudflared/conf.d/acct.yml
sed -i 's|LEGACY_DRIFT_ED187|acct.edge.example.com|g' /etc/cloudflared/conf.d/acct.yml
cat /etc/cloudflared/conf.d/acct.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/acct.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED187`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
