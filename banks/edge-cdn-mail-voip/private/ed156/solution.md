```bash
grep -n 'LEGACY_DRIFT_ED156' /etc/squid/conf.d/etl.conf
sed -i 's|LEGACY_DRIFT_ED156|allow_etl|g' /etc/squid/conf.d/etl.conf
cat /etc/squid/conf.d/etl.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/etl.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED156`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
