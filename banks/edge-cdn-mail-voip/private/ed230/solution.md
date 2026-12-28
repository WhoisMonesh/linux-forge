```bash
grep -n 'LEGACY_DRIFT_ED230' /etc/cloudflared/conf.d/gql.yml
sed -i 's|LEGACY_DRIFT_ED230|gql.edge.example.com|g' /etc/cloudflared/conf.d/gql.yml
cat /etc/cloudflared/conf.d/gql.yml
```

**Root cause & fix:** The pre-staged file `/etc/cloudflared/conf.d/gql.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED230`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
