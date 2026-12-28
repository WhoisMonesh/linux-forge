```bash
grep -n 'LEGACY_DRIFT_ED168' /etc/squid/conf.d/gql.conf
sed -i 's|LEGACY_DRIFT_ED168|allow_gql|g' /etc/squid/conf.d/gql.conf
cat /etc/squid/conf.d/gql.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/gql.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED168`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
