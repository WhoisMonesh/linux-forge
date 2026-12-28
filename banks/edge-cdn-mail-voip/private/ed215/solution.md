```bash
grep -n 'LEGACY_DRIFT_ED215' /etc/cloudflared/conf.d/dns.yml
sed -i 's|LEGACY_DRIFT_ED215|dns.edge.example.com|g' /etc/cloudflared/conf.d/dns.yml
cat /etc/cloudflared/conf.d/dns.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/dns.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED215`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
